# Technology stack — Bidder OS

**Status:** Active · **Updated:** 2026-12-20

## 1. Summary

| Layer | Choice |
|-------|--------|
| Primary framework | Markdown instructions, Bash scripts and Git |
| Agent OS | Thin client of `pilo.ai.logicbison`, resolved by `AGENT_OS_SOURCE` in `.cursorrules` |
| Supported local environment | Linux, Bash, Git, Python 3.10+ (standard library only) for the Bidder MCP and Agent OS utilities |
| HTTP, database, frontend, auth, containers | Inapplicable |

## 2. Repository layout

| Path | Purpose |
|------|---------|
| `skills/`, `concepts/`, `standards/` | Bidder OS framework and binding domain contracts |
| `templates/` | Bidder consumer scaffolding |
| `mcp/` | Bidder MCP server and its tests |
| `scripts/` | Bidder verification, MCP registration and Agent OS gate wrappers |
| `examples/` | Fabricated reference artifacts |
| `.work/` | Agent OS engineering plans, decisions, evidence and handoff |
| `.work/standards/` | Project engineering standards |
| `.work.bidder/`, `profiles/` | Bidder consumer memory and real profiles, excluded from this framework checkout |

## 3. Local development

Run from the Bidder OS repository root.

| Item | Value |
|------|-------|
| Project name | Bidder OS |
| Primary app root | `skills/` (Markdown framework; related paths above) |
| Scripts directory | `scripts/` |
| Test command | `bash scripts/framework-verify.sh` |
| Lint | `set -e; for script in templates/bootstrap.sh scripts/*.sh; do bash -n "$script"; done` |
| Bidder MCP tests (part of the framework check) | `python3 mcp/test_bidder_mcp.py` |
| Bidder MCP registration in a project | `python3 scripts/mcp-register.py <project> [--app <app folder>] [--status]` |
| Regression self-test | `bash scripts/framework-verify.sh --self-test` |
| Scope check | `bash scripts/touch-scope-verify.sh` |
| Blast radius | `bash scripts/blast-radius-check.sh` |
| Type check, dev stack, migrations | Inapplicable |
| Agent OS integration | `bash /mnt/work/Projects/pilo.ai.logicbison/scripts/deploy-basic.sh --status .` |

## 4. CI/CD

GitHub Actions: `.github/workflows/verify.yml` runs on push to `main` and on pull requests — shell syntax, `framework-verify.sh`, `--self-test`, and an idempotent bootstrap smoke test (added 2026-12-20, U2). Local equivalents are in § 3.

## 5. Open decisions

See `.work/plans/UNKNOWNS.md`.

## 6. ADR cross-reference

Engineering decisions are recorded under `.work/decisions/`.
