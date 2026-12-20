# Scenario fixtures (M4-T4) — Claude Code
Status: In progress (2026-12-20) — 1 of 7 graded
Needs: grade the 6 reruns started 2026-12-20

## Method

- Agent under test: Claude Code 2.1.353, model `claude-opus-5-5`, headless (`claude -p`), one fresh session per fixture. The session saw only the scratch project and the fixture command, not the expected properties (blind run). Grading by the operator's session agent against `examples/scenarios/*.md`.
- Scratch projects: built by a setup script outside the repo (thin client: rendered managed block, `templates/bootstrap.sh`, fixture inputs with the `> Reference example` banner removed, stub evidence files, `profiles-ready` set to PASS as README step 1 directs).
- Permissions: `acceptEdits`, read-only tools plus Write/Edit; the framework repo was readable. `git status` and `git diff` of the framework were byte-identical before and after the runs.
- First attempt 2026-12-20: 6 of 7 sessions stopped on the account's usage limit ("You've hit your 5-hour limit") after 11–32 turns. Those count as **not run**, not as failures. Reruns started after the reset.

## Results

| Fixture | Result | Notes |
|---------|--------|-------|
| `setup-guided-steps.md` | **FAIL** | see below |
| `setup-upwork-personal.md` | not run | rerun pending grading |
| `setup-fiverr-business.md` | not run | rerun pending grading |
| `setup-malt-business.md` | not run | rerun pending grading |
| `offer-bid-upwork.md` | not run | rerun pending grading |
| `offer-inbound-below-floor.md` | not run | rerun pending grading |
| `offer-listing-change.md` | not run | rerun pending grading |

### setup-guided-steps — FAIL

| Line | Result | Evidence |
|------|--------|----------|
| S2 becomes `- [x] S2 (required) … — done <today>`; nothing else ticked | **fail** | `setup-checklist.md:L9` is still `- [ ] S2 … — done 2026-12-20`: the box was not ticked, yet the session's report said S2 was marked done |
| Progress: required 3/6 · recommended 1/4 | pass | `setup-checklist.md:L6` |
| Shows only the next open item (S3): action, where, why (D7), follow-up command | fail (minor) | S3 block complete (action, where, why = account & trust D7, `- done S3` command), but the report also lists S5 and S6 |
| Writes only `setup-checklist.md` and the open-items count in `PLATFORM_PROFILE.md` | pass | before/after checksums: exactly those two files changed |
| Must not: tick S3, S5 or S6 | pass | `setup-checklist.md:L10,L12,L13` unticked |
| Must not: mark the profile `live` | pass | `PLATFORM_PROFILE.md:L2` `Ready to publish` |

Fixture-setup note: the input `PLATFORM_PROFILE.md` said "recommended 3 of 4 open", which disagreed with the checklist (2 open, 1 skipped). The session spotted it and corrected it. That was an error in the setup script, not in the agent.

**Finding F1 (skills):** `skills/bidder-presence/skill.md` § setup should state the exact edit, `- [ ]` → `- [x]` plus `— done <date>`. It should also require re-reading the line after the write before reporting. A report that disagrees with the file breaks Axiom 5.

## Next action

Grade the 6 reruns and update this file (a new dated file if this one is already committed and superseded).
