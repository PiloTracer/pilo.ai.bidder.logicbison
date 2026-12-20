---
name: bidder-session
description: >-
  Session open, close, context, status, and scoped git operations for
  Bidder OS. Verbs: start (load context, mark HANDOFF Open), status
  (read-only snapshot), context (read-only full load), close (write
  HANDOFF/NEXT/UNKNOWNS; commit only when asked), commit / commit push
  (standalone checkpoint; session stays open), add (stage only). Commit
  scope depends on repo role: in the Bidder OS source repo commit applies
  repo-wide; in a consumer project it applies to `.work.bidder/` only.
  Never commits unless the invocation includes commit or push. Aliased
  as session-control.
---

# bidder-session

**Purpose:** Bookend AI work sessions so the next chat (or human) can resume without guessing. Start loads context and marks the session open. Close saves state. Commit/add checkpoint work mid-session. Context loads read-only.

Honors the **operator handoff contract** in `skills/SKILL_DEPENDENCIES.md`: every operator-facing close ends in Form A or Form B.

**Hard rules:**

- **Default close:** never `git commit` or `git push`. Only with `commit` / `push` modifiers.
- **Always** show the commit message — drafted, used, or `none — working tree clean`.
- **Commit scope (binding):** resolve repo role before any git step:

```bash
ROOT="$(git rev-parse --show-toplevel 2>/dev/null)"
if [ -f "$ROOT/skills/bidder-session/skill.md" ]; then ROLE=source; else ROLE=target; fi
```

| Role | Commit scope |
|------|--------------|
| source (framework repo) | repo-wide `git add -A` |
| target (consumer project) | `git add -A -- .work.bidder profiles` only |

- Commit format: `BID-<n>: description` when a ref is known, else `type: description`. No `Co-authored-by:` trailers, no agent attribution.
- If the directory is not a git repository, skip git steps and say so — never `git init` without being asked.
- Every mode except `context`/`status` ends with a completion checklist (`pass` | `fail` | `skip` + evidence).

---

## I0 — Files & scope

| File | Purpose |
|------|---------|
| `.work.bidder/context/HANDOFF.md` | Session context, what was done, what's next |
| `.work.bidder/plans/NEXT.md` | Ordered next tasks |
| `.work.bidder/plans/UNKNOWNS.md` | Open questions |
| `.work.bidder/gates.md` | Gate ledger (profiles-ready state) |
| `profiles/README.md` | Core profile index — project root (id, kind, audit state, last audit) |
| `profiles/platforms/README.md` | Platform profile index — project root (platform × profile, state, sync) |
| `.work.bidder/opportunities/tracker.md` | Opportunity stage ledger + brief summary |

Missing skeleton → redirect: `To proceed: @bidder-bootstrap init`.

**Source repo without a skeleton** (role = source, i.e. `skills/bidder-session/skill.md` exists and `.work.bidder/` does not): this is framework work, not a bidding project. Do not redirect to bootstrap (it would put operator memory inside the framework). Instead run `bash scripts/framework-verify.sh`, report its RESULT, and ask what framework change the session is for. HANDOFF is not written; nothing else is.

---

## Modes

### start

1. Read HANDOFF, NEXT, UNKNOWNS, gates.md, `profiles/README.md`, `profiles/platforms/README.md`, tracker. Legacy layout (`.work.bidder/profiles/` with real profiles, no `profiles/`) → report it first with `@bidder-profile migrate`.
2. Report: gate state (one line), core profiles (ids + kind + audit state), platform profiles (live / drafted / stale per platform × profile), open opportunities (stage counts), top 3 NEXT items.
3. Mark HANDOFF `Open <date> — <goal>` (goal from invocation args, else carry over).
4. Close per contract (Form A unless something needs attention).

### status

Read-only compact snapshot: gate, profile count, tracker stage counts, HANDOFF line, first NEXT item. No writes.

### context

Read-only full load of all I0 files + each certified PROFILE.md's capability table. No writes. Report what loaded; flag stale HANDOFF or dirty tree.

### close

1. Summarize session work from what actually happened this session.
2. Write HANDOFF: `Closed <date>` + what changed + in-flight items.
3. Refresh NEXT.md (ordered) and UNKNOWNS.md (new questions only).
4. Draft commit message; commit/push only if requested (per scope rule).
5. Completion checklist (§ below). Close per contract.

### commit / commit push / add (standalone)

Stage + (optionally) commit the scope. **No** HANDOFF/NEXT writes — session stays open. Show the draft/used message. `add` stages without committing.

---

## Completion checklist (start/close/commit)

| # | Check |
|---|-------|
| 1 | I0 files exist; skeleton confirmed or redirect issued |
| 2 | gates.md read; profiles-ready state reported |
| 3 | tracker.md read; in-flight opportunities listed |
| 4 | HANDOFF marked Open (start) or Closed (close) |
| 5 | NEXT/UNKNOWNS refreshed on close |
| 6 | If commit requested: role resolved; scope staged (target: `-- .work.bidder profiles`); commit verified with SHA |
| 7 | Commit message shown in report |
| 8 | Secrets scan: no credentials/client-identifying data written into HANDOFF |

---

## Anti-patterns

- Claiming "context loaded" without reading HANDOFF and tracker.
- Committing on plain `close`.
- Staging outside `.work.bidder/` and `profiles/` in a target project.
- Writing secrets or client names into HANDOFF.
- `git init` / `git add -A` repo-wide in a target without being asked.
- Ignoring an unrecognized parameter silently — report it with a warning.
