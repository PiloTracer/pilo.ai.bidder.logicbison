# RISK_REGISTRY - planning registry

**Updated:** 2026-12-20 · **Maintained by:** plan-foundation / plan-master

Status: **Open** | **Mitigated** | **Accepted** | **Closed**

| ID | Risk | Category | Likelihood | Impact | Mitigation | Status | Owner |
|----|------|----------|------------|--------|------------|--------|-------|
| R1 | Scope creep before foundation complete | process | M | M | plan-foundation gates; no broad coding until implementation-ready | Open | eng |
| R2 | Agent marks gate pass without evidence | process / agent | M | M | `.cursorrules` Completion Gate; code-verify | Mitigated | eng |
| R3 | Secrets committed to git | security | L | H | `.cursorrules` secrets scan; pre-commit | Open | eng |
| R4 | Shared framework path becomes unreachable | dependency | M | H | Run deploy-basic update after relocation; stop when source unavailable | Mitigated | Engineering |
| R5 | Domain memory leaks into framework maintenance checkout | data isolation | L | H | Separate engineering .work and downstream Bidder memory; verify consumer bootstrap | Mitigated | Engineering |
| R6 | Guidance quality (setup, offers) cannot be proven by structural checks | quality | H | H | Graded rubrics (FR1, FR6) and scenario fixtures (FR10) | Open | Engineering |
| R7 | Platform facts (ranking, fees, limits, account types) drift silently | knowledge | H | M | Dated facts, `Last verified` + 90-day verifier warning (FR3), PLATFORM_NOTES overrides | Open | Operator |
| R8 | Most milestones edit protected files and stall without same-message approval | process | M | M | Each milestone lists its protected files up front for one approval | Open | Operator |
| R9 | Pasted market data carries prompt injection | security | M | M | Research files store pasted content as untrusted data (FR2, master plan §12) | Open | Engineering |

## Review log

| Date | Reviewer | Action |
|------|----------|--------|
| 2026-12-20 | integration | Bootstrap and local dependency risks recorded |
| 2026-12-20 | plan-repair brownfield | R6–R9 added from the Draft master plan |
