# NEXT - engineering backlog

**Updated:** 2026-12-20

## Done

| Item | Artifact |
|------|----------|
| Agent OS thin-client integration | .cursorrules, DOCS_TECH_STACK.md, opencode.json and .work |
| Local change-safety gate integration | scripts/touch-scope-verify.sh and scripts/blast-radius-check.sh |
| Integration verification | .work/context/HANDOFF.md and .work/analysis/20261220-mod06-agent-os-integration.md |
| Brownfield plan repair | .work/plans/foundation/20261220-01-*, 20261220-04-*; .work/decisions/20261220-00{1,2,3}-*; .work/plans/full/20261220-full-plan.md (Draft) |
| Protect `templates/profiles/**` | .cursorrules § Protected Files; .work/PROTECTED_SURFACES.json |
| CI workflow (M4-T2, U2) | .github/workflows/verify.yml — steps run locally 2026-12-20 |
| Improvement review + a1 (CLAUDE.md, .claude/skills) + a2 (.cursorrules drift, verifier check 10) | 2026-12-20 |
| Owner confirmations: docs 01/04, ADR 003, U4 weights | "approve all" 2026-12-20 |
| Master plan M1–M3 + M4-T1 (v0.4.0) | setup score, guided setup, listing standard, research, dossier freshness, offer score, price position, pattern library, examples, scenario fixtures, verifier checks 19–22 — CHANGELOG v0.4.0 |

## Blocked on owner

| Item | Notes |
|------|-------|
| M4-T3 cross-client (U3) | Run the scenario fixtures in each agent client the operator uses |

## Recommended next

| Priority | Item | Notes |
|----------|------|-------|
| 0 | M4-T4: grade the 6 rerun fixtures (1/7 graded: guided-steps FAIL) | `.work/reports/20261220-scenarios-claude-code.md` |
| 0b | Fix F1 (presence `setup` must tick the box and re-read before reporting) and the `bidder-session` "session-control" alias collision | `skills/bidder-presence/skill.md`, `skills/bidder-session/skill.md` |
| 1 | ~~Update the consumer project's managed block~~ | done 2026-12-20 — block refreshed, OFFER_PATTERNS.md created |
| 2 | `@plan-foundation certify plan-master-ready` | Last formal gap (brownfield waiver covers it meanwhile) |
| 3 | Owner triage of improvement review R1–R10 (a1/a2 done) | `.work/analysis/20261220-improvement-review.md` |

## Current iteration

M1–M3, M4-T1 and M4-T2 done 2026-12-20 (master plan §19, v1.1).

| ID | Task | FR | Status |
|----|------|----|--------|
| M4-T4 | First run of the 7 scenario fixtures; record in `.work/reports/` | FR10 | in progress — 1/7 graded (FAIL), 6 reruns to grade |
| M4-T2 | CI workflow (U2) | NFR3 | done 2026-12-20 |
| M4-T3 | Cross-client smoke check (U3) | NFR5 | blocked |

## Concept / NFR registry

| Concept | Status | Evidence |
|---------|--------|----------|
| MOD-06 | Done | .work/analysis/20261220-mod06-agent-os-integration.md |
