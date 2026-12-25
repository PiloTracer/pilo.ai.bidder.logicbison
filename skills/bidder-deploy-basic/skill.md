---
name: bidder-deploy-basic
description: >-
  Thin-client bootstrap of Bidder OS into a target project. Writes ONLY
  the minimal scaffold — a .cursorrules managed block (with the
  BIDDER_SOURCE pointer to the source framework), a root AGENTS.md
  pointer to .cursorrules when the target has none, the .work.bidder/
  skeleton, and the registration of the Bidder MCP in .mcp.json and
  opencode.json. Framework assets (skills, standards, concepts, scripts) are
  NOT copied; the agent resolves them from the source at runtime per the
  block's source-resolution rule. A target that already runs another OS
  framework keeps its .cursorrules: this skill appends one managed block
  between BIDDER_OS_BEGIN/END markers and later refreshes only that
  region. Modes: deploy (default), update (block refresh + self-heal),
  status (read-only verification), --no-merge (never touch an existing
  .cursorrules). Target path is required when invoked from the source.
  Never modifies the source.
---

# bidder-deploy-basic

**Purpose:** Wire Bidder OS into a consumer project as a **thin client**: the project owns `.cursorrules` (one managed block) + `AGENTS.md` (a pointer to `.cursorrules`) + the `bidder` entry in `.mcp.json` and `opencode.json` + `profiles/` (core and platform profiles) + `.work.bidder/` (memory); skills, standards, concepts, and scripts stay in the **source** and are loaded on demand via the `BIDDER_SOURCE` pointer.

Honors the **operator handoff contract** in `skills/SKILL_DEPENDENCIES.md`.

**Contrast:** a *fat-client* deploy (vendoring the full framework into the target) is out of scope for v0.1. Thin-client is the default and only shipped mode.

---

## Parse invocation

| User says | Direction | Mode |
|-----------|-----------|------|
| `@bidder-deploy-basic - /path/to/target` | outbound (from source) | deploy: full block + skeleton |
| `@bidder-deploy-basic` (from target) | in-place | idempotent re-run; existing block left as is |
| `@bidder-deploy-basic update` (from target) | in-place | refresh the managed block + re-sync source pointer + self-heal skeleton |
| `@bidder-deploy-basic - /path/to/target update` | outbound (from source) | same as `update`, applied to the named target |
| `@bidder-deploy-basic status` (from target) / `@bidder-deploy-basic - /path/to/target status` (from source) | report | read-only verification (§ Verify) |
| `… update app /path/to/app` (also with deploy) | either | the same, and connects the companion app in that folder. Needed once; later runs keep it |
| `@bidder-deploy-basic --no-merge` | in-place | never touches an existing `.cursorrules` |

**Default:** bare invocation runs `deploy` (merge semantics): create `.cursorrules` when absent, append the managed block when the file belongs to another framework, no-op when already wired. **Target path is REQUIRED when invoked from the source repo.**

---

## Deploy protocol

1. **Resolve source** `BIDDER_ROOT` (this framework's root). Validate `templates/cursorrules.bidder.template`, `templates/bootstrap.sh`, and `skills/` exist. If validation fails → stop with the exact missing path.
2. **Resolve target** = named path, else cwd. Refuse if target == source.
3. **`.cursorrules`:**
   - No file → render `templates/cursorrules.bidder.template`, substituting `REPLACE_BIDDER_SOURCE` → absolute source root.
   - File owned by another framework → append the block between `<!-- BIDDER_OS_BEGIN -->` and `<!-- BIDDER_OS_END -->`. Existing bytes preserved. `--no-merge` opts out.
   - Block already present → refresh only that region (update mode); never duplicate.
   - `--force` overwrite requires the operator to name `confirm-overwrite-cursorrules`; otherwise BLOCKED with the content that would be lost.
3b. **`AGENTS.md`** (every mode that writes: `deploy`, `update`, `--no-merge`): if the target root has no `AGENTS.md`, copy `templates/AGENTS.md.template` there verbatim. Its only role is to point agents to `.cursorrules`; it holds no rules. An existing `AGENTS.md` is never overwritten or edited: if it does not link to `.cursorrules`, report `[WARN]` with the suggested line ``All agent rules live in [`.cursorrules`](.cursorrules).`` for the operator to add.
4. **Skeleton:** run `REPO_ROOT=<target> bash <source>/templates/bootstrap.sh` (copy-if-missing; never clobbers existing memory).
4b. **Bidder MCP** (every mode that writes): run `python3 <source>/scripts/mcp-register.py <target>`, plus `--app <path>` when the operator named an app. It adds or refreshes only the `bidder` entry, for Claude Code and OpenCode. Without an app the server is registered too, and the skills work on the files. Tell the operator to start a new session and to approve the `bidder` server when the client asks. Exit code 1: report its `[FAIL]` lines; never repair a damaged settings file yourself.
5. **Verify** (§ below) and surface findings. In `update`, unrepairable findings fail the deploy; elsewhere they are reported with a repair hint.
6. **Source untouched.** This skill writes only to the target.

---

## Verify (every mode; `status` runs this alone)

| Check | Pass when |
|-------|-----------|
| Block markers | `BIDDER_OS_BEGIN`/`END` paired, appear exactly once |
| Source pointer | `BIDDER_SOURCE=` set and the path resolves to a Bidder OS root (`skills/bidder-session/skill.md` exists there) |
| Source-resolution rule | block contains the rule telling the agent where skills/standards live |
| Skeleton | `.work.bidder/` has gates.md, HANDOFF.md, NEXT.md, tracker.md; project root has `profiles/README.md` and `profiles/platforms/README.md` (legacy `.work.bidder/profiles/` → `[FAIL]` with `@bidder-profile migrate`) |
| Bidder MCP | `python3 <source>/scripts/mcp-register.py <target> --status` exits with 0; copy its lines into the report |
| Leftover tokens | no `REPLACE_*` tokens anywhere in the block |
| Agent pointer | root `AGENTS.md` exists and links to `.cursorrules` (missing → `[FAIL]`, repaired by `update`; present without the link → `[WARN]`) |
| Foreign-framework collision | target `.cursorrules` keeps its other frameworks' content intact |

Report as `[PASS]/[FAIL] <check> — <evidence>` lines.

---

## Edge cases

| Situation | Behavior |
|-----------|----------|
| Target already wired | the block stays as it is; refresh the MCP registration; report the block state; suggest `update` |
| `update` on a target with no `.cursorrules` and no skeleton | nothing to refresh: report it, then run the `deploy` protocol (render the block, run bootstrap) and say in the report that `update` fell back to `deploy` |
| Pointer stale (source moved) | `update` re-syncs; `deploy` refuses to clobber and tells the operator to run `update` |
| Target is this source repo | BLOCKED — deploy into a consumer, not into the framework |
| `.cursorrules` unreadable/unwritable | report exact error; never work around with sudo |
| `app <path>` without `bin/bidder-data` there | the script refuses it; report the path |
| `.mcp.json` or `opencode.json` is not valid JSON | the script leaves it alone; report the reason |
| Unrecognized modifier | report with a warning; never ignore silently |

## Anti-patterns

- Copying skills/standards into the target (that is fat-client, not shipped).
- Putting rules in `AGENTS.md`, or overwriting an `AGENTS.md` the target already has.
- Replacing a `.cursorrules` that belongs to another framework.
- Appending a second block when one exists.
- Writing to the source framework "to keep things in sync".
