#!/usr/bin/env python3
"""Tests of the Bidder MCP server and its registration, with an invented project and app."""

import json
import re
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "mcp"))
import bidder_mcp  # noqa: E402

NEW = {
    "io.modelcontextprotocol/protocolVersion": "2026-07-28",
    "io.modelcontextprotocol/clientCapabilities": {},
}
# Answers with its own request, or with the file "answer" next to it
APP = """#!/usr/bin/env python3
import json, pathlib, sys
fixed = pathlib.Path(__file__).with_name("answer")
request = json.load(sys.stdin)
print(fixed.read_text() if fixed.exists() else json.dumps({"protocol": 1, "ok": True, "result": {"got": request, "how": sys.argv[1:]}}))
"""


class Base(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.dir = Path(folder.name).resolve()
        self.project = self.dir / "project with space"
        self.app = self.dir / "app"
        self.project.mkdir()
        (self.app / "bin").mkdir(parents=True)
        (self.app / "bin/bidder-data").write_text(APP)
        (self.app / "bin/bidder-data").chmod(0o755)

    def app_says(self, answer):
        (self.app / "bin/answer").write_text(answer if isinstance(answer, str) else json.dumps(answer))

    def talk(self, *messages, app=True):
        """Sends the messages, closes stdin and returns the answers by id."""
        lines = [m if isinstance(m, str) else json.dumps({"jsonrpc": "2.0", **m}, ensure_ascii=False) for m in messages]
        command = [sys.executable, str(ROOT / "mcp/bidder_mcp.py"), "--project", str(self.project)]
        done = subprocess.run(
            command + (["--app", str(self.app)] if app else []), input="\n".join(lines) + "\n", text=True,
            capture_output=True, timeout=30, encoding="utf-8",
        )  # fmt: skip
        self.assertEqual(done.returncode, 0, done.stderr)
        self.log = done.stderr
        answers = [json.loads(line) for line in done.stdout.splitlines()]  # Nothing else may be on stdout
        self.assertTrue(all(a["jsonrpc"] == "2.0" for a in answers))
        return {a["id"]: a for a in answers}

    def call(self, name, arguments=None, app=True):
        params = {"name": name, "arguments": arguments or {}, "_meta": NEW}
        result = self.talk({"id": 1, "method": "tools/call", "params": params}, app=app)[1]["result"]
        return json.loads(result["content"][0]["text"]), result["isError"]


class Protocol(Base):
    def test_clients_that_open_with_initialize(self):
        got = self.talk(
            {"id": 1, "method": "initialize", "params": {"protocolVersion": "2025-06-18", "capabilities": {}}},
            {"method": "notifications/initialized"},
            {"id": "two", "method": "tools/list"},
            {"id": 3, "method": "ping"},
            {"id": 4, "method": "tools/call", "params": {"name": "bidder_status"}},
            {"id": 5, "method": "resources/list"},
        )
        self.assertEqual(got[1]["result"]["protocolVersion"], "2025-06-18")
        self.assertEqual(got[1]["result"]["serverInfo"]["name"], "bidder")
        self.assertEqual(len(got["two"]["result"]["tools"]), 11)
        self.assertEqual(got[3]["result"], {})
        self.assertNotIn("resultType", got[4]["result"])
        self.assertEqual(got[5]["error"]["code"], -32601)
        self.assertEqual(len(got), 5)

    def test_an_unknown_old_version_gets_the_newest_old_one(self):
        got = self.talk({"id": 1, "method": "initialize", "params": {"protocolVersion": "2030-01-01"}})
        self.assertEqual(got[1]["result"]["protocolVersion"], "2025-11-25")

    def test_clients_that_send_the_version_each_time(self):
        got = self.talk(
            {"id": 1, "method": "server/discover", "params": {"_meta": NEW}},
            {"id": 2, "method": "tools/list", "params": {"_meta": NEW}},
            {"id": 3, "method": "tools/call", "params": {"_meta": NEW, "name": "sync", "arguments": {}}},
            {"id": 4, "method": "ping", "params": {"_meta": NEW}},
        )
        found = got[1]["result"]
        self.assertEqual(found["supportedVersions"], ["2026-07-28"])
        self.assertEqual(found["_meta"]["io.modelcontextprotocol/serverInfo"]["name"], "bidder")
        for n in (1, 2):
            self.assertIn(got[n]["result"]["cacheScope"], ("public", "private"))
            self.assertIsInstance(got[n]["result"]["ttlMs"], int)
        self.assertTrue(all(got[n]["result"]["resultType"] == "complete" for n in (1, 2, 3)))
        self.assertEqual(got[4]["error"]["code"], -32601)

    def test_wrong_messages_are_protocol_errors(self):
        other = {**NEW, "io.modelcontextprotocol/protocolVersion": "1900-01-01"}
        half = {"io.modelcontextprotocol/protocolVersion": "2026-07-28"}
        got = self.talk(
            {"id": 1, "method": "tools/list", "params": {"_meta": other}},
            {"id": 2, "method": "tools/list", "params": {"_meta": half}},
            {"id": 3, "method": "tools/list"},
            {"id": 4, "method": "tools/call", "params": {"_meta": NEW, "name": "delete_offer"}},
            {"id": 5, "method": "tools/call", "params": {"_meta": NEW, "name": "sync", "arguments": []}},
            {"id": 6, "method": "tools/list", "params": []},
            {"id": 7},
        )
        self.assertEqual(got[1]["error"]["code"], -32022)
        self.assertEqual(got[1]["error"]["data"], {"supported": ["2026-07-28"], "requested": "1900-01-01"})
        self.assertEqual([got[n]["error"]["code"] for n in (2, 3, 4, 5, 6)], [-32602] * 5)
        self.assertEqual(got[7]["error"]["code"], -32600)
        self.assertEqual(self.talk("{broken")[None]["error"]["code"], -32700)
        self.assertEqual(self.talk("[]")[None]["error"]["code"], -32600)

    def test_a_cancelled_call_gets_no_answer(self):
        (self.app / "bin/bidder-data").write_text("#!/bin/sh\nsleep 1\n")
        got = self.talk(
            {"id": 1, "method": "tools/call", "params": {"_meta": NEW, "name": "sync"}},
            {"method": "notifications/cancelled", "params": {"requestId": 1}},
        )
        self.assertEqual(got, {})


class Calls(Base):
    def test_the_app_gets_the_request_as_it_is(self):
        text = "Zeile 1\nZeile 2 – \"quoted\" 'x' $HOME 🎯"
        got, failed = self.call("save_offer", {"files": {"cover-letter.md": text}})
        self.assertFalse(failed)
        self.assertEqual(got["how"], ["call"])
        self.assertEqual(
            got["got"],
            {
                "protocol": 1, "project": str(self.project), "tool": "save_offer",
                "arguments": {"files": {"cover-letter.md": text}},
            },
        )  # fmt: skip
        self.assertIn("save_offer", self.log)
        self.assertNotIn("Zeile", self.log)

    def test_status_answers_in_every_state(self):
        self.assertEqual(self.call("bidder_status")[0]["mode"], "database")
        self.assertEqual(self.call("bidder_status", app=False)[0]["reason"]["code"], "not_registered")
        for code, mode in (
            ("no_app", "files"), ("no_users", "files"), ("app_stopped", "stopped"), ("app_unreachable", "unknown"),
            ("wrong_project", "unknown"),
        ):  # fmt: skip
            self.app_says({"protocol": 1, "ok": False, "error": {"code": code, "message": "m", "next": "n"}})
            got, failed = self.call("bidder_status")
            self.assertEqual((got["mode"], got["reason"]["next"], failed), (mode, "n", False))
            got, failed = self.call("list_opportunities")
            self.assertEqual((got["error"]["code"], failed), (code, True))

    def test_an_app_that_answers_something_else_is_outdated(self):
        for answer in ("Mode: database", "", {"protocol": 2, "ok": True, "result": {}}, {"protocol": 1, "ok": True}):
            self.app_says(answer)
            self.assertEqual(self.call("sync")[0]["error"]["code"], "app_outdated")
        (self.app / "bin/bidder-data").unlink()
        self.assertEqual(self.call("sync")[0]["error"]["code"], "app_unreachable")

    def test_the_contract_names_every_tool_and_no_other(self):
        page = (ROOT / "concepts/opportunity-store/README.md").read_text(encoding="utf-8")
        table = page.split("## 2. Tools")[1].split("\n## ")[0]
        self.assertEqual(set(re.findall(r"^\| `(\w+)`", table, re.M)), bidder_mcp.NAMES)


class Registration(Base):
    def register(self, *more, expect=0):
        done = subprocess.run(
            [sys.executable, str(ROOT / "scripts/mcp-register.py"), str(self.project), *more],
            capture_output=True, text=True, timeout=30,
        )  # fmt: skip
        self.assertEqual(done.returncode, expect, done.stdout + done.stderr)
        return done.stdout

    def read(self, name):
        return json.loads((self.project / name).read_text())

    def state(self):
        return {p.name: (p.read_text(), p.stat().st_mtime_ns) for p in self.project.iterdir()}

    def test_added_once_and_other_entries_stay(self):
        (self.project / "opencode.json").write_text('{\n\t"model": "x",\n\t"mcp": {"other": {"type": "remote"}}\n}\n')
        self.register(expect=1, *["--status"])
        self.assertEqual(list(self.state()), ["opencode.json"])
        self.register("--app", str(self.app))
        words = [
            "python3", str(ROOT / "mcp/bidder_mcp.py"), "--project", str(self.project), "--app", str(self.app),
        ]  # fmt: skip
        self.assertEqual(self.read(".mcp.json"), {"mcpServers": {"bidder": {"command": words[0], "args": words[1:]}}})
        self.assertEqual(
            self.read("opencode.json"),
            {
                "model": "x",
                "mcp": {"other": {"type": "remote"}, "bidder": {"enabled": True, "type": "local", "command": words}},
            },
        )
        before = self.state()
        self.register()  # Keeps the app without being told again
        self.register("--status")
        self.assertEqual(self.state(), before)

    def test_a_moved_app_is_reported_and_replaced(self):
        self.register("--app", str(self.app))
        data = self.read("opencode.json")
        data["mcp"]["bidder"]["enabled"] = False
        (self.project / "opencode.json").write_text(json.dumps(data))
        moved = self.app.rename(self.dir / "moved")
        self.assertIn("[FAIL] app", self.register("--status", expect=1))
        self.register("--app", str(moved))
        self.assertIn(str(moved), self.read(".mcp.json")["mcpServers"]["bidder"]["args"])
        self.assertFalse(self.read("opencode.json")["mcp"]["bidder"]["enabled"])
        self.register("--app", str(self.dir), expect=2)

    def test_damaged_settings_are_left_alone(self):
        for text in ("{ // comment\n}", "[]", '{"mcpServers": []}'):
            (self.project / ".mcp.json").write_text(text)
            self.assertIn("[FAIL] .mcp.json", self.register(expect=1))
            self.assertEqual((self.project / ".mcp.json").read_text(), text)
        self.assertIn("bidder", self.read("opencode.json")["mcp"])

    def test_without_an_app_the_registration_is_complete(self):
        self.assertIn("none registered", self.register())
        self.register("--status")
        self.register(expect=2, *["--app", str(self.project)])


if __name__ == "__main__":
    unittest.main()
