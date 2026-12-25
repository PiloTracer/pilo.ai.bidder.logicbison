# NEXT - engineering backlog

**Updated:** 2026-12-24

## Active session

None - closed 2026-12-24. Last: Bidder MCP server and registration, opportunity-store contract, consumer managed block updated on `/mnt/data/pilo.ai.bidder.project`. Gates: framework verify PASS, self-test PASS, shell syntax PASS. Earlier: Platform eligibility review and expertise refresh for the six operator-requested marketplaces (`.work/reports/20261221-platform-eligibility-review.md`).

## Done

| Item | Artifact |
|------|----------|
| Bidder MCP server, registration script, opportunity-store contract and skill updates; verifier check 24 | 2026-12-24 — `mcp/bidder_mcp.py`, `scripts/mcp-register.py`, `concepts/opportunity-store/README.md` |
| Six-platform knowledge, payout and market refresh; presence plan/setup, corrected examples/capture cards and alias | `.work/reports/20261221-platform-eligibility-review.md` and `.work/reports/20261221-platform-guidance-verification.md` |
| Operator opportunity flow — `bidder-pipeline` + `opportunity-flow` concept (SPEC approve-ready) | 2026-12-20 — `.work/features/operator-opportunity-flow/` |
| Agent OS thin-client integration | .cursorrules, DOCS_TECH_STACK.md, opencode.json and .work |
| Local change-safety gate integration | scripts/touch-scope-verify.sh and scripts/blast-radius-check.sh |
| Integration verification | .work/context/HANDOFF.md and .work/analysis/20261220-mod06-agent-os-integration.md |
| Brownfield plan repair | .work/plans/foundation/20261220-01-*, 20261220-04-*; .work/decisions/20261220-00{1,2,3}-*; .work/plans/full/20261220-full-plan.md (Draft) |
| Protect `templates/profiles/**` | .cursorrules § Protected Files; .work/PROTECTED_SURFACES.json |
| CI workflow (M4-T2, U2) | .github/workflows/verify.yml — steps run locally 2026-12-20 |
| Improvement review + a1 (CLAUDE.md, .claude/skills) + a2 (.cursorrules drift, verifier check 10) | 2026-12-20 |
| All-platform examples (8 kits), dossier Official resources, F1–F3 | 2026-12-20 |
| Owner confirmations: docs 01/04, ADR 003, U4 weights | "approve all" 2026-12-20 |
| Master plan M1–M3 + M4-T1 (v0.4.0) | setup score, guided setup, listing standard, research, dossier freshness, offer score, price position, pattern library, examples, scenario fixtures, verifier checks 19–22 — CHANGELOG v0.4.0 |

## Blocked on owner

| Item | Notes |
|------|-------|
| M4-T3 cross-client (U3) | Run the scenario fixtures in each agent client the operator uses |

## Recommended next

| Priority | Item | Notes |
|----------|------|-------|
| 0a | ~~Protected registrations for `bidder-pipeline`~~ — applied 2026-12-20 (owner "approve all"); verify + self-test PASS | SPEC §12 |
| 0a1 | ~~Refresh the consumer project's managed block~~ — done 2026-12-20; refreshed again 2026-12-24 with the Bidder MCP rule, skeleton and MCP verified PASS | `/mnt/data/pilo.ai.bidder.project/.cursorrules` |
| 0a2 | ~~Run the 3 pipeline fixtures~~ — done 2026-12-20: round 1 1/3 → fixes F5–F7 → round 2 3/3 PASS + targeted review-fix and `sent` runs; SPEC Approved | `.work/reports/20261220-scenarios-pipeline-claude-code.md` |
| 0a5 | Run `examples/scenarios/pipeline-run-upwork.md` against an agent with the new opportunity records (already committed) | `concepts/opportunity-records/README.md` |
| 0a4 | Try organized-text input on a real sample | `@bidder-pipeline triage - <text file>` in the consumer project; rules: `concepts/opportunity-flow/README.md` §2 |
| 0a3 | Pipeline paths not yet measured: `run` without `profiles-ready` (R4), `--follow`, `continue` after `pass`; other clients (M4-T3) | `examples/scenarios/pipeline-run-upwork.md` § Must not |
| 0 | ~~Rerun the 4 failed M4-T4 fixtures~~ — done 2026-12-20: 4/4 PASS, 7 of 7 overall. F4 tightened in the skills | `.work/reports/20261220-scenarios-claude-code.md` § Round 2 |
| 0b | ~~Fix the `bidder-session` "session-control" alias collision~~ — corrected 2026-12-21; example-coverage verifier enhancement remains | `skills/bidder-session/skill.md`; `scripts/framework-verify.sh` (protected) |
| 0c | Give thin-client consumers Claude Code native skill loading (`.claude/skills`) via `@bidder-deploy-basic` | Consumer checked 2026-12-20: block identical to template, otherwise up to date |
| 1 | ~~Update the consumer project's managed block~~ | done 2026-12-20 — block refreshed, OFFER_PATTERNS.md created |
| 2 | `@plan-foundation certify plan-master-ready` | Last formal gap (brownfield waiver covers it meanwhile) |
| 3 | Owner triage of improvement review R1–R10 (a1/a2 done) | `.work/analysis/20261220-improvement-review.md` |

## Current iteration

M1–M3, M4-T1 and M4-T2 done 2026-12-20 (master plan §19, v1.1).

| ID | Task | FR | Status |
|----|------|----|--------|
| M4-T4 | First run of the 7 scenario fixtures; record in `.work/reports/` | FR10 | first run done 2026-12-20 — 3 PASS · 4 FAIL; fixes + rerun pending |
| M4-T2 | CI workflow (U2) | NFR3 | done 2026-12-20 |
| M4-T3 | Cross-client smoke check (U3) | NFR5 | blocked |

## Concept / NFR registry

| Concept | Status | Evidence |
|---------|--------|----------|
| MOD-06 | Done | .work/analysis/20261220-mod06-agent-os-integration.md |
| MOD-01, MOD-06, MOD-07 | 2026-12-21 review | `.work/analysis/20261221-platform-guidance-concepts.md` |
