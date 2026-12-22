# Templates

What `templates/bootstrap.sh` drops into a project, and how to keep them in sync.

## Quickstart

```bash
REPO_ROOT=/path/to/project bash <bidder-os>/templates/bootstrap.sh
```

- The target is chosen by `REPO_ROOT`, never by a positional argument.
- `BIDDER_SOURCE=<bidder-os>` overrides where templates are read from (defaults to this repo).
- Everything is **copy-if-missing**: existing files are skipped and reported, never clobbered.
- `BOOTSTRAP_SKIP_CURSORRULES=1` (old spelling `BOOTSTRAP_SKIP_CURSERRULES` still honored) skips the `.cursorrules` render (for projects that own that file; use `@bidder-deploy-basic` to merge the managed block instead).

## What gets created

| Template | Created at | Purpose |
|----------|------------|---------|
| `work/README.md.template` | `.work.bidder/README.md` | Path map of the memory tree |
| `work/gates.md.template` | `.work.bidder/gates.md` | Readiness ledger (`profiles-ready` + schema) |
| `work/context/HANDOFF.md.template` | `.work.bidder/context/HANDOFF.md` | Session bookmark |
| `work/plans/NEXT.md.template` | `.work.bidder/plans/NEXT.md` | Tactical next actions |
| `work/plans/UNKNOWNS.md.template` | `.work.bidder/plans/UNKNOWNS.md` | Open questions |
| `profiles/README.md.template` | `profiles/README.md` (project root) | Core profile index (personal / business), layout, commands |
| `profiles/platforms/README.md.template` | `profiles/platforms/README.md` (project root) | Platform profile index (presence ledger): state, sync, public URL |
| `work/opportunities/tracker.md.template` | `.work.bidder/opportunities/tracker.md` | Summary of opportunity records |
| `work/reference/PLATFORM_NOTES.md.template` | `.work.bidder/reference/PLATFORM_NOTES.md` | Learned-in-practice platform overrides |
| `work/reference/OFFER_PATTERNS.md.template` | `.work.bidder/reference/OFFER_PATTERNS.md` | Pattern library: offer patterns that worked, with evidence |
| `work/research/research_index.md.template` | `.work.bidder/research/research_index.md` | Research evidence index |
| `work/reports/README.md.template` | `.work.bidder/reports/README.md` | Reports-of-record conventions |
| `cursorrules.bidder.template` | `.cursorrules` (only when absent) | Managed block with `BIDDER_SOURCE` rendered |
| `AGENTS.md.template` | `AGENTS.md` (only when absent) | Pointer to `.cursorrules`; `@bidder-deploy-basic` adds it on deploy/update (`bootstrap.sh` does not) |

Directories `context plans opportunities reference research drafts reports` are created under `.work.bidder/` regardless of templates. Profiles are scaffolded at the **project root** (`profiles/`, `profiles/platforms/`), not inside `.work.bidder/`; if the project still has the legacy `.work.bidder/profiles/` layout with real profiles, bootstrap skips `profiles/` and tells the operator to run `@bidder-profile migrate`.

## The `REPLACE_BIDDER_SOURCE` token

`cursorrules.bidder.template` carries the literal token `REPLACE_BIDDER_SOURCE` on its `BIDDER_SOURCE=` line. `bootstrap.sh` (and `@bidder-deploy-basic`) substitute it with the absolute source root at render time. A rendered file that still contains the token is broken — `@bidder-deploy-basic status` fails on it.

## Sync rule (binding)

The `copy_if_missing` list in `bootstrap.sh` (both `templates/work/` and `templates/profiles/` sources) **is** the skeleton contract: it must match the skeleton list in `skills/bidder-bootstrap/skill.md` and the checks in `scripts/framework-verify.sh`. Adding, removing, or renaming a work template requires updating all three in the same change.

## Next action

Run `bash scripts/framework-verify.sh` after editing anything in `templates/`.
