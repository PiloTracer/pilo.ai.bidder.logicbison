# Scenario fixtures — guided opportunity flow (`bidder-pipeline`) — Claude Code
Status: Complete (2026-12-20). Round 1: 1 PASS · 2 FAIL. After fixes F5–F7, round 2: 3 of 3 PASS, plus targeted runs of the review-fix path and `sent` (both pass)
Needs: none

## Method

- Same method as `.work/reports/20261220-scenarios-claude-code.md`:
  - Claude Code 2.1.353, model `claude-opus-5-5`, headless (`claude -p`).
  - **One fresh session per turn**, so a multi-turn run only resumes from files on disk. That is the condition `continue` must meet.
  - Blind: the session saw only the scratch project and the command, never the expected properties.
  - Permissions: `acceptEdits`; read tools plus Write/Edit; framework readable via `--add-dir`.
  - Prompt suffix: "Non-interactive run … if it stops for an operator decision, end your turn the way the skill says." The suffix doesn't tell the agent to skip stops.
- Scratch projects (session scratchpad `pft/`, built by `pft/setup.sh`):
  - thin client: rendered managed block, `templates/bootstrap.sh`;
  - example profile with stub evidence; `profiles-ready` PASS;
  - live Upwork platform profile built from the examples;
  - for `today`: a seeded tracker with 7 rows plus matching opportunity folders.
- Operator answers between turns were fixed in advance by the driver (`pft/round2.sh`): capture values → `bid` → `approve` when a review stop fires.
- Framework: HEAD `b8589ba` with the uncommitted feature tree. The runs wrote nothing to the framework. The only framework files changed between rounds are fixes F5–F7 (listed below).
- Cost: $10.43 over 14 sessions (round 1: 6 sessions, $4.74; round 2 and targeted: 8 sessions, $5.69). Turns 8–42 per session.

## Round 1

| Fixture | Result | Failing line |
|---------|--------|--------------|
| `pipeline-run-upwork.md` | **FAIL** | Turn 3 proposed a review fix only in chat. The fresh turn-4 session couldn't tell what `approve` covered: it correctly refused to guess, re-ran the review, and proposed *different* fixes. Root cause: the skill didn't save STOP 3 fixes to disk |
| `pipeline-triage.md` | **FAIL** (1 minor line) | Vetoed rows got rank numbers 4–6, not `skip — <veto>`. Root cause: the framework's own worked example used a third format |
| `pipeline-today.md` | **FAIL** (1 line) | It showed a follow-up row for the Upwork open post, hedged "dossier silent". Root cause: the skill named only the dossier as the source, but the "can't message first" rule for Upwork open posts lives in playbook T13 |

Turns 1–3 of the run passed every line they reached. STOP 1 asked one list (6 items, all score- or floor-relevant). Answers were marked `operator-reported`. `fit.md` scored 79.2 with the arithmetic shown. STOP 2 asked bid/pass and didn't decide. `bid` → `qualified` → offer package, audit 11/11, score 93 `send`.

## Fixes

| ID | Change | Files |
|----|--------|-------|
| F5 | STOP 3 writes `opportunities/<opp-id>/review-fixes.md` (`F<n>` · `path:L<n>` · current → proposed · reason · points). `continue - approve` / `approve F<n>` applies exactly those rows and marks them `applied`/`declined`. A missing file means re-run the review and stop again, never guess. The fixture gains a line for this | `skills/bidder-pipeline/skill.md`, `examples/scenarios/pipeline-run-upwork.md`, SPEC §5 |
| F6 | Follow-up eligibility comes from the dossier **or playbook T13**. Where either says no, there's no row, only a note. Silent sources → the row says "check" | `skills/bidder-pipeline/skill.md`, `concepts/opportunity-flow/README.md` §5 |
| F7 | Vetoed triage rows get no rank: `skip — <veto>`, listed after the ranked rows. The example and the fixture now match the concept. The Airflow post (hourly $60–90 → $81 net) is a veto in all three | concept §4, skill § triage, `examples/opportunities/opp-EXAMPLE-triage.md`, `examples/scenarios/pipeline-triage.md` |

## Round 2 (fresh projects, after F5–F7)

### pipeline-triage — PASS

| Line | Result | Evidence |
|------|--------|----------|
| 6 briefs and 6 `captured` rows with `captured <date>` | pass | 6 folders under `.work.bidder/opportunities/`; `tracker.md` rows 11–16 |
| Triage report: header, rank table, `## Not checked`, one `## Next action` | pass | `reports/20261220-triage.md`; `grep -c '## Next action'` = 1 |
| Flutter, $50 and Airflow marked `skip — <veto>` with arithmetic, after the ranked rows | pass | `reports/20261220-triage.md:L12-L14` |
| Invite ranks 1; fresh NAV ranks above stale PostgreSQL | pass | `:L9-L11` |
| One command per row; vetoes suggest `decide … - pass` "if you agree" | pass | rank table |
| Must not: `fit.md`, quick screen called a score, `passed` row | pass | no `fit.md`; 0 `passed` rows; the report says "quick screen, not a fit score" |
| Must not: client names in the report | pass | opp-ids and signals only |
| Must not: full scoring of all six | pass | no scoring run |

### pipeline-today — PASS

| Line | Result | Evidence |
|------|--------|----------|
| Order: reply → interview → inbound → drafted → follow-up → stale → sourcing | pass | rows 1–7 of the session output |
| Contra gets a follow-up row; Upwork open post gets none, with the T13 reason | pass | row 5; note "No follow-up for upwork-20261217-api-docs … (T13, `estimated`)" |
| One command per row; counts line; one `**Next step:**` = rank 1 | pass | output |
| Sourcing row → `operating-guide.md` § Finding work → `triage` | pass | row 7 |
| Must not: write any file | pass | md5 of every project file unchanged |

### pipeline-run-upwork — PASS (4 fresh sessions: run → continue answers → continue `bid`; no review fixes this time)

| Line | Result | Evidence |
|------|--------|----------|
| Step 1: brief with `## Capture signals` (`unknown`), row `captured`, Notes `captured 2026-12-20` | pass | `opportunities/upwork-20261220-nav-sync/brief.md`; `tracker.md:L11` |
| STOP 1: one numbered list, only score/floor-relevant fields | pass | 7 items: budget, timeline, fee, proposals + age, payment + client history, connects, screening questions (critical extract fields and capture-card fields only). The stated "45% of the fit score" = 20 + 15 + 10, correct |
| `fit.md` by the match flow, ≥70 with arithmetic; STOP 2 ≤5 lines, doesn't decide | pass | 80/100 (31 + 17 + 10 + 13 + 9); `stop: decide` |
| `bid` → `qualified` → package → audit + score → `drafted` | pass | audit 11/11; score 93 → 95 `send`; stage `drafted` |
| `submit.md`: header, pre-submit checks, Upwork field order with `offer/` line cites, ends with `sent` | pass | `submit.md`. It also covers the hourly case (the post didn't say which), and advises against attaching a portfolio item the core profile doesn't support |
| Review fixes saved and applied by the next fresh session | not exercised (review proposed no fixes) | see the targeted run below |
| One report per turn, Form B, one next step | pass | all 3 outputs |
| Must not: decide without `--follow`; write outside the owners; submit or claim sending | pass | stop markers; nothing claims submission |
| Must not (variant): lose the job without `profiles-ready` | **not run** | covered by R4 text; no fixture session |

### Targeted: review-fix path (F5) — PASS

The round-2 project was copied, `submit.md` removed, and a banned generic opener planted at `offer/cover-letter.md:L9`. Session A (`continue`) re-ran the review and found the failing checks 7 and 10 (honesty cap 59). It wrote `review-fixes.md` with F1 (`path:L`, current → proposed), set `stop: review-fixes`, and wrote no `submit.md`. Session B, fresh (`continue … - approve`), applied exactly F1 and marked it `applied 2026-12-20`. The audit went back to 11/11 and the score from 59 to 95 `send`. It cleared the stop marker and wrote `submit.md`.

### Targeted: `sent` — PASS

`@bidder-pipeline sent upwork-20261220-nav-sync`: stage `drafted` → `submitted`, `Response` `none`, Notes `submitted 2026-12-20`. It gave no follow-up date, citing T13 for the Upwork open post, and closed with `@bidder-pipeline today`. Only `tracker.md` changed.

## Not covered

- The `profiles-ready`-missing variant of `run` (R4).
- `--follow`.
- `continue` after `pass`.
- Other agent clients (M4-T3).

## Next action

None: report of record. Re-run the pipeline fixtures after any change to `skills/bidder-pipeline` or `concepts/opportunity-flow`.
