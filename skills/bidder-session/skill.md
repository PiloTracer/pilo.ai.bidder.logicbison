---
name: bidder-session
description: >-
  Session open, close, context, status, and scoped git operations for
  Bidder OS. Verbs: start (load context, mark HANDOFF Open), status
  (read-only snapshot), context (read-only full load), close (write
  HANDOFF/NEXT/UNKNOWNS; commit only when asked), commit / push / commit
  push (standalone checkpoint; session stays open), close commit / close
  commit push, add (stage only). Commit scope depends on repo role: in the
  Bidder OS source repo commit applies repo-wide; in a consumer project it
  applies to `.work.bidder/` and `profiles/`. A whole-tree word (full,
  whole, complete, tree) commits every changed file regardless of scope or
  blast radius. Never commits unless the invocation includes commit or
  push. Use bidder-session for bidding workflows; Agent OS session-control
  handles engineering maintenance.
---

# bidder-session

**Purpose:** Bookend AI work sessions so the next chat (or human) can resume without guessing. Start loads context and marks the session open. Close saves state. Commit/add checkpoint work mid-session. Context loads read-only.

Honors the **operator handoff contract** in `skills/SKILL_DEPENDENCIES.md`: every operator-facing close ends in Form A or Form B.

**Hard rules:**

- **Default close:** never `git commit` or `git push`. Only with `commit` / `push` modifiers.
- **Always** show the commit message — drafted, used, or `none — working tree clean`.
- **Verbs and modifiers** — every invocation below is valid; parse the words in any order:

| Invocation | Close (HANDOFF/NEXT/UNKNOWNS) | Commit | Push |
|------------|-------------------------------|--------|------|
| `@bidder-session close` | yes | no — draft message only | no |
| `@bidder-session commit` | no — session stays open | yes | no |
| `@bidder-session push` | no — session stays open | yes, if the scope is dirty | yes |
| `@bidder-session commit push` | no | yes | yes |
| `@bidder-session close commit` | yes | yes | no |
| `@bidder-session close push` / `close commit push` | yes | yes | yes |
| `@bidder-session add` | no | stage only | no |

  `push` always implies `commit`: commit whatever in-scope changes exist, then push the branch. With nothing to commit, push the commits already ahead of the remote; nothing ahead → report `nothing to push`. Close writes HANDOFF/NEXT before the commit, so they go into the same commit.
- **Whole-tree trigger:** if the invocation contains any of the words `full`, `whole`, `complete`, `completo`, `tree`, `todo` (any case; e.g. `close commit push full`, `commit whole tree`), stage **every** changed and untracked path (`git add -A`) in either repo role. Scope limits, touch-scope lists and blast-radius results do not apply: a `risk: high` or out-of-scope result never blocks or shrinks the commit or the push. Only the secrets exclusion below still applies. A whole-tree word without `commit`/`push` (e.g. `close full`) changes only the suggested `git add` in the draft.
- **Secrets (every commit path, whole tree included):** never stage paths matching `credentials/`, `.env`, `.env.*` (except `.env.example`), `*.pem`, `*.p12`, `*.key`, `*.pfx`, `*.p8`, `*id_rsa*`, `*.token`, `*.secret`. If one is dirty, unstage it, commit the rest, and list it in the report.
- **Commit scope (binding):** resolve repo role before any git step:

```bash
ROOT="$(git rev-parse --show-toplevel 2>/dev/null)"
if [ -f "$ROOT/skills/bidder-session/skill.md" ]; then ROLE=source; else ROLE=target; fi
```

| Role | Commit scope |
|------|--------------|
| source (framework repo) | repo-wide `git add -A` |
| target (consumer project) | `git add -A -- .work.bidder profiles` only |
| either, with a whole-tree word | repo-wide `git add -A` (minus secrets) |

- Commit format: `BID-<n>: description` when a ref is known, else `type: description`. No `Co-authored-by:` trailers, no agent attribution.
- If the directory is not a git repository, skip git steps and say so — never `git init` without being asked.
- Every mode except `context`/`status` ends with a completion checklist (`pass` | `fail` | `skip` + evidence).

---

## I0 — Load, files & scope

**Step 0 — load the data. Do this first, before opening any opportunity file.** If the project has the Bidder MCP (a `bidder` entry in `.mcp.json` or `opencode.json`), the opportunity may also live in an app's database, and the files alone can be out of date or incomplete. Call `bidder_status`; with mode `database`, then call `sync` and `list_opportunities`. On `start`, also call `get_changes` with the date of the last session.

This applies to `start`, `status`, `context` and `close`. `sync` only brings both sides in step, so it is allowed in the read-only modes. Rules for every mode, tool and error: `concepts/opportunity-store/README.md`. No `bidder` entry → work on the files. An app that runs this skill itself has already loaded everything and skips this step. Otherwise every report starts with `Data: database` or `Data: files` (or `stopped` / `unknown` with the reason).

| File | Purpose |
|------|---------|
| `.work.bidder/context/HANDOFF.md` | Session context, what was done, what's next |
| `.work.bidder/plans/NEXT.md` | Ordered next tasks |
| `.work.bidder/plans/UNKNOWNS.md` | Open questions |
| `.work.bidder/gates.md` | Gate ledger (profiles-ready state) |
| `profiles/README.md` | Core profile index — project root (id, kind, audit state, last audit) |
| `profiles/platforms/README.md` | Platform profile index — project root (platform × profile, state, sync) |
| `.work.bidder/opportunities/tracker.md` | Summary of every opportunity record (`opportunities/<opp-id>/opportunity.md`) |

Missing skeleton → redirect: `To proceed: @bidder-bootstrap init`.

**Source repo without a skeleton** (role = source, i.e. `skills/bidder-session/skill.md` exists and `.work.bidder/` does not): this is framework work, not a bidding project. Do not redirect to bootstrap (it would put operator memory inside the framework). Instead run `bash scripts/framework-verify.sh`, report its RESULT, and ask what framework change the session is for. HANDOFF is not written; nothing else is.

---

## Modes

### start

1. Read HANDOFF, NEXT, UNKNOWNS, gates.md, `profiles/README.md`, `profiles/platforms/README.md`, tracker. Legacy layout (`.work.bidder/profiles/` with real profiles, no `profiles/`) → report it first with `@bidder-profile migrate`.
2. Report: data mode (`database` / `files` / `stopped` / `unknown`, plus open sync problems and AI results waiting for a decision), gate state (one line), core profiles (ids + kind + audit state), platform profiles (live / drafted / stale per platform × profile), open opportunities (stage counts), top 3 NEXT items.
3. Mark HANDOFF `Open <date> — <goal>` (goal from invocation args, else carry over).
4. Close per contract (Form A unless something needs attention).

### status

Read-only compact snapshot: data mode, gate, profile count, tracker stage counts, HANDOFF line, first NEXT item. No writes.

### context

Read-only full load of all I0 files + each certified PROFILE.md's capability table. No writes. Report what loaded; flag stale HANDOFF or dirty tree.

### close

1. With mode `database`, call `sync` and carry any open problem into HANDOFF. Summarize session work from what actually happened this session.
2. Write HANDOFF: `Closed <date>` + what changed + in-flight items.
3. Refresh NEXT.md (ordered) and UNKNOWNS.md (new questions only).
4. Draft commit message; commit/push only if requested (per scope rule).
5. Completion checklist (§ below). Close per contract.

### commit / push / commit push / add (standalone)

Stage + commit the scope (whole tree on a whole-tree word), then push when `push` is present. **No** HANDOFF/NEXT writes — session stays open. Show the draft/used message, the SHA and the push result (`<old>..<new> <branch>`). `add` stages without committing. A push rejected by the remote (non-fast-forward, auth) is reported as **fail** with the git output; never force-push unless the operator asks in the same message.

---

## Completion checklist (start/close/commit)

| # | Check |
|---|-------|
| 1 | I0 files exist; skeleton confirmed or redirect issued |
| 2 | gates.md read; profiles-ready state reported |
| 3 | tracker.md read; in-flight opportunities listed |
| 4 | HANDOFF marked Open (start) or Closed (close) |
| 5 | NEXT/UNKNOWNS refreshed on close |
| 6 | If commit requested: role resolved; scope staged (target: `-- .work.bidder profiles`; whole-tree word: `git add -A` minus secrets); commit verified with SHA |
| 6b | If push requested (`push` alone included): pushed, `<old>..<new>` shown, branch in sync with its remote |
| 7 | Commit message shown in report |
| 8 | Secrets scan: no credentials/client-identifying data written into HANDOFF |

---

## Anti-patterns

- Claiming "context loaded" without reading HANDOFF and tracker.
- Committing on plain `close`.
- Treating `@bidder-session push` as invalid, or pushing without committing the dirty scope first.
- Dropping files from a whole-tree commit because of scope or blast radius.
- Staging outside `.work.bidder/` and `profiles/` in a target project without a whole-tree word.
- Writing secrets or client names into HANDOFF.
- `git init` / `git add -A` repo-wide in a target without being asked (a whole-tree word is asking).
- Ignoring an unrecognized parameter silently — report it with a warning.
