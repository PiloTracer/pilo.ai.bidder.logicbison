# Platform guidance verification — 2026-12-21

Status: In review (2026-12-21)  
Needs: remaining full behavioral fixtures require a longer or lower-effort test runner.

## Structural and integration checks

| Command | Observed result |
|---|---|
| `bash scripts/framework-verify.sh` | exit 0, `RESULT: PASS` |
| `bash scripts/framework-verify.sh --self-test` | exit 0, `RESULT: PASS`; caught 13 planted defects |
| `for script in templates/bootstrap.sh scripts/*.sh; do bash -n "$script"; done` | exit 0, shell syntax PASS |
| `.github/workflows/verify.yml` bootstrap smoke reproduced locally | exit 0, both required files present; repeat created no files |
| `bash scripts/touch-scope-verify.sh` | exit 0, `touch-scope: pass (all changed files in declared scope)` |
| `bash scripts/blast-radius-check.sh` | exit 2, `risk: high`; `verdict: warn — high blast radius but all files in declared scope (touch-scope pass)` |
| `bash /mnt/work/Projects/pilo.ai.logicbison/scripts/deploy-basic.sh --status .` | exit 0, `cursorrules-verify: PASS` |
| `git diff --check` | exit 0 |
| Focused read-only Python assertions | exit 0, six slugs/dossier sections with dated eligibility, reliability, market sources and capture guidance; outdated EU-only, PPH free-credit and Contra near-zero competition assertions absent; presence registry reference and alias correction present |

## Agent fixture evidence

Codex CLI 0.179.0, `gpt-6.2-sol`, ephemeral, workspace-write sandbox, subagents disabled; scratch root `/tmp/bidder-platform-fixtures.hBrbNh`. Inputs are fabricated copies of repository fixtures, with example evidence paths populated and `profiles-ready` seeded as prescribed by the fixture README. Baseline commands used high reasoning and 180/210-second deadlines. Several timed out while drafting. The targeted Malt/CR selection cases and pipeline continuations used medium reasoning and longer 240/360-second windows after the timeout evidence. No external platform operations occurred. Output paths below are relative to scratch root.

| Fixture | Result | Observed evidence |
|---|---|---|
| setup-upwork-personal | Incomplete — exit 124 | `upwork.out`; three of six files generated, no final profile audit. |
| setup-fiverr-business | Incomplete — exit 124 | `fiverr.out`; profile-copy/listings drafted, no final audit. |
| setup-malt-business (updated CR/company scenario) | PASS on final targeted rerun, exit 0 | First run timed out; medium rerun covered docs in S2/S3 but missed listing them in S1 as specified. Tightened `bidder-presence` to name docs and payout authorization in S1 and Needs. `malt-final/profiles/platforms/malt/rivera-integrations/PLATFORM_PROFILE.md:L3,L10,L19,L56–60` states legal form, country, unresolved verification, 74→79/100, D7 caveat and D8 N/A. `setup-checklist.md:L7–9` names passport, proof, statutes, beneficial ownership and MangoPay route, all unticked. `profile-copy.md:L31` gives €800/day gross $110/h, estimated $96.03/h net after modeled commission/payout costs, above $85. Spanish copy with French gap. Final report and index show drafted. |
| setup-guided-steps | PASS, exit 0 | `guided/.../setup-checklist.md:L2,L5–7` S2 ticked, S3 open, 3/6 required and 1/4 recommended; `guided.out` patch lines 1113–1116 list exactly two files changed, final response shows S3 only. |
| offer-bid-upwork | Incomplete — exit 124 | `bid.out`; six files created, tracker still qualified. |
| offer-inbound-below-floor | Incomplete — exit 124 | `inbound.out`; six files created, tracker still qualified. |
| offer-listing-change | Incomplete — exit 124 | `listing.out`; tracker drafted and six files present, but runner timed out before final reporting. |
| pipeline-run-upwork | Partial — exit 0 for capture and both continuations | `run/.../brief.md:L41` capture signals, `fit.md:L27` 78/100, `tracker.md:L11` drafted after explicit operator bid, `submit.md:L7–28` present; offer 96 and self-reported 11/11 audit. Full fixture not passed: its date expectation is hardcoded to earlier session; it expects two screening answers but input provides no screening questions (generated sheet correctly says none supplied); Stop 1 also requested timeline/channel/connects/client history beyond the fixture's enumerated list. Review-fix and no-ready variants not run here. |
| pipeline-triage | PASS, exit 0 | `triage/.../reports/20261221-triage.md:L7–28` ranked invite, NAV, PostgreSQL, three skip vetoes with arithmetic and one command/row; six briefs and six captured rows, zero fit files. |
| pipeline-today | PASS, exit 0 | `today.out` shows prescribed seven-row order, Contra follow-up in existing conversation, Upwork open-post no follow-up, one Next step; shell calls read-only. Reconstructed existing conversation context for Contra to exercise permission-compatible follow-up. |
| Additional CR presence plan | PASS on medium rerun, exit 0 | `plan-fast/.work.bidder/plans/plan_presence.md:L5–34,L51–56` recommends two platforms (Freelancer and Fiverr); Contra score high but deferred until actual wallet confirmed; Guru deferred for payout/market checks; PPH annual commitment and Malt registration considered, costs modeled; no invented country support. High-effort duplicate timed out. |

Four of ten repository fixtures passed (Malt, guided setup, triage, today), one partially verified, five incomplete due test-runner deadlines. The additional six-platform selection scenario passed. Do not treat timeout output as proof of a complete behavioral pass. Prior Claude Code results remain historical, not evidence for this diff. All targeted research/planning changes were exercised, and structural verification passed. Headless full-suite timeouts repeat across independent fixtures; remaining baseline reruns are recorded as open rather than repeatedly consuming sessions with the same slow runner.

## Next action

Run the remaining incomplete fixtures with `codex exec --no-subagents --ephemeral --sandbox workspace-write -c 'model_reasoning_effort="medium"'` and sufficient time, using fresh scratch projects and the fixture commands in `examples/scenarios/README.md`.
