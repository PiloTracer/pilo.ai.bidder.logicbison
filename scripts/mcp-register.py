#!/usr/bin/env python3
"""Registers the Bidder MCP in a Bidder project, for Claude Code (.mcp.json) and OpenCode (opencode.json).

    python3 scripts/mcp-register.py <project folder> [--app <app folder>]   add or refresh the "bidder" entry
    python3 scripts/mcp-register.py <project folder> --status               report only

The app folder is given once; later runs keep it. Every other entry and setting keeps its value.
Exit codes: 0 fine, 1 something is missing, wrong or was left alone, 2 wrong use.
"""

import argparse
import json
import os
import re
import sys
from pathlib import Path

SERVER = Path(__file__).resolve().parent.parent / "mcp" / "bidder_mcp.py"
FILES = {".mcp.json": "mcpServers", "opencode.json": "mcp"}  # File and the setting that lists the servers


def command(project, app):
    return ["python3", str(SERVER), "--project", str(project), *(["--app", str(app)] if app else [])]


def entry(file, words):
    """What must be in the entry. Other values in it, such as "enabled": false, belong to the operator."""
    if file == ".mcp.json":
        return {"command": words[0], "args": words[1:]}
    return {"type": "local", "command": words}


def words_of(file, found):
    """The command of an existing entry, or an empty list."""
    if not isinstance(found, dict):
        return []
    words = [found.get("command"), *(found.get("args") or [])] if file == ".mcp.json" else found.get("command")
    return words if isinstance(words, list) and all(isinstance(w, str) for w in words) else []


def load(path, setting):
    """Text and content of a file. Raises ValueError with the reason when it must be left alone."""
    if not path.exists():
        return "", {}
    text = path.read_text(encoding="utf-8")
    data = json.loads(text)
    if not isinstance(data, dict) or not isinstance(data.get(setting, {}), dict):
        raise ValueError(f'"{setting}" is not a list of servers')
    return text, data


def save(path, old, data):
    indent = re.search(r"^([ \t]+)\S", old, re.M)
    step = indent[1] if indent else "  "
    target = path.resolve()
    draft = target.with_name(target.name + ".new")
    draft.write_text(json.dumps(data, indent=step, ensure_ascii=False) + "\n", encoding="utf-8")
    if target.exists():
        os.chmod(draft, target.stat().st_mode & 0o777)
    os.replace(draft, target)


def main():
    parser = argparse.ArgumentParser(description="Registers the Bidder MCP in a Bidder project")
    parser.add_argument("project")
    parser.add_argument("--app")
    parser.add_argument("--status", action="store_true")
    given = parser.parse_args()
    project = Path(given.project).resolve()
    if not project.is_dir() or project == SERVER.parent.parent:
        parser.error(f"not a Bidder project: {project}")
    app = Path(given.app).resolve() if given.app else None
    if app and not (app / "bin" / "bidder-data").is_file():
        parser.error(f"no companion app there: {app}/bin/bidder-data does not exist")

    failed, loaded = False, {}
    for file, setting in FILES.items():
        try:
            loaded[file] = load(project / file, setting)
        except (OSError, ValueError) as e:
            failed = True
            print(f"[FAIL] {file} - left alone, it cannot be read as JSON settings: {e}")
    known = [words_of(file, data.get(FILES[file], {}).get("bidder")) for file, (_, data) in loaded.items()]
    if not app:
        app = next((w[w.index("--app") + 1] for w in known if "--app" in w[:-1]), None)

    for file, (text, data) in loaded.items():
        servers = data.get(FILES[file], {})
        old = servers.get("bidder")
        want = entry(file, command(project, app))
        if isinstance(old, dict) and all(old.get(k) == v for k, v in want.items()):
            print(f"[PASS] {file} - registered")
        elif given.status:
            failed = True
            print(f"[FAIL] {file} - the bidder entry is {'missing' if old is None else 'wrong or out of date'}")
        else:
            new = {} if file == ".mcp.json" else {"enabled": True}
            servers["bidder"] = {**new, **(old if isinstance(old, dict) else {}), **want}
            data[FILES[file]] = servers
            save(project / file, text, data)
            print(f"[PASS] {file} - {'added' if old is None else 'refreshed'}")
    if not app:
        print("[PASS] app - none registered: skills work on the files")
    elif (Path(app) / "bin" / "bidder-data").is_file():
        print(f"[PASS] app - {app}")
    else:
        failed = True
        print(f"[FAIL] app - {app}/bin/bidder-data does not exist; run again with --app")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
