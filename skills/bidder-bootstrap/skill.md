---
name: bidder-bootstrap
description: >-
  Scaffold the .work.bidder/ memory skeleton in a project (or this repo
  when self-hosted). Modes: init (create skeleton via
  templates/bootstrap.sh, copy-if-missing, report what was created vs
  skipped), status (read-only: which skeleton files exist, which are
  missing). Promotes no gates; hands off to @bidder-profile create.
---

# bidder-bootstrap

**Purpose:** Create or verify the `.work.bidder/` skeleton — the memory Bidder OS skills read and write. Idempotent: existing files are never overwritten.

Honors the **operator handoff contract** in `skills/SKILL_DEPENDENCIES.md`. Documents created follow the **document clarity contract** (Status/Needs header; one `## Next action`).

---

## I0 — Resolution

```bash
REPO_ROOT="${1:-.}"          # target project root; default = cwd
SRC="<bidder-os-source>"     # this framework's root (self-hosted: cwd)
```

Refuse to run if `REPO_ROOT` resolves to the source repo itself **and** a skeleton already exists there — that is an update, not an init; report and stop.

---

## Modes

### init

1. Run the scaffold:

```bash
REPO_ROOT="$REPO_ROOT" bash "$SRC/templates/bootstrap.sh"
```

2. The script is **copy-if-missing**: every existing file is skipped and reported, never clobbered.
3. Verify the skeleton — project root: `profiles/README.md`, `profiles/platforms/README.md`; `.work.bidder/`: `README.md`, `gates.md`, `context/HANDOFF.md`, `plans/NEXT.md`, `plans/UNKNOWNS.md`, `opportunities/tracker.md`, `reference/PLATFORM_NOTES.md`, `reference/OFFER_PATTERNS.md`, `research/research_index.md`, `reports/README.md`, `drafts/`.
4. Report created vs skipped per path.
5. Close per contract:
   - Form B when a profile is needed next: `**Next step:** @bidder-profile create personal - <path to your CV/portfolio/docs>` (or `business`)
   - Form A when the skeleton was already complete.

### status

Read-only: list skeleton paths (both trees) with `exists` / `missing`; flag a legacy `.work.bidder/profiles/` layout (→ `@bidder-profile migrate`); report whether `profiles-ready` is PASS in `gates.md`. No writes.

---

## Skeleton created

```text
profiles/                       (project root — the operator's identity)
├── README.md                   (core profile index: personal / business)
└── platforms/README.md         (platform profile index / presence ledger)

.work.bidder/                   (pipeline memory)
├── README.md
├── gates.md
├── context/HANDOFF.md
├── plans/NEXT.md · plans/UNKNOWNS.md
├── opportunities/tracker.md    (summary of opportunity records)
├── reference/PLATFORM_NOTES.md
├── reference/OFFER_PATTERNS.md
├── research/research_index.md
├── reports/README.md
├── drafts/
```

## Anti-patterns

- Overwriting an existing HANDOFF/NEXT/tracker (copy-if-missing is binding).
- Promoting `profiles-ready` here — bootstrap touches no gate.
- Running `init` inside a consumer project's git history by mistake — resolve REPO_ROOT explicitly when cwd is the source repo.
