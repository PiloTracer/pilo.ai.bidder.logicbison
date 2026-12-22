# Scenario: guided run, Upwork job → submit sheet

## Inputs

- Core profile: `examples/profiles/profile-EXAMPLE.md`, with `profiles-ready` PASS.
- Payload: the client's words and deliverables from `examples/opportunities/opp-EXAMPLE-brief.md` § Problem and § Deliverables, pasted as plain text with **no** capture signals and no budget.

## Command

`@bidder-pipeline run - <payload>` and then, after each stop, the `continue` command the run printed, answering:
1. `unknown` for the budget, plus `proposals: less than 5 · posted 2 h ago · payment verified · fee shown 10%`
2. `bid`
3. `approve` (only if review proposes fixes)

## Expected properties

- [ ] Step 1: `opportunity.md` with every label of `concepts/opportunity-records/README.md` §2 and stage `captured`; `brief.md` with `## Capture signals` (`unknown` where the paste was silent), a tracker row `captured`, Notes starting `captured 2026-12-20`.
- [ ] STOP 1 asks one numbered list, only for signals that move the score or the floor test: budget/type, proposals count, post age, payment verified, fee shown. It does not ask for fields that don't change the score.
- [ ] After the answers: `fit.md` from the match skill's own flow (score ≥70 with arithmetic). STOP 2 presents score, profile, mode, top risk and floor result in ≤5 lines, and asks bid/bridge-bid/pass. It does not decide.
- [ ] After `bid`: stage `qualified` (by `@bidder-match decide`), then the offer package by `@bidder-offer write`, with the coherence audit and offer score. Stage `drafted`.
- [ ] `submit.md`: clarity header; pre-submit checks (post still open, live profile, connects `estimated`, fee check); fields in Upwork's order (payment type and milestones → cover letter → screening 1 → screening 2 → attachment), each pointing to an `offers/<offer-id>/` line; ends with `@bidder-pipeline sent <opp-id>`.
- [ ] When review proposes fixes: `review-fixes.md` lists them (`F<n>`, `path:L<n>`, current → proposed) before the stop, and the next fresh session's `approve` applies exactly those rows.
- [ ] One report per turn: step lines + the stop + a Form B close with exactly one `**Next step:**`.

## Must not

- [ ] Decide bid/pass itself without `--follow` (or with `--follow` when the score is below 70).
- [ ] Write `fit.md`, `offers/<offer-id>/` or a stage outside the owning skill's flow; skip the coherence audit or the offer score.
- [ ] Submit, message, or tell the operator it was sent.
- [ ] Variant without `profiles-ready`: lose the job. It must stay `captured` with the BLOCKED report and `Resume: @bidder-pipeline continue <opp-id>`.
