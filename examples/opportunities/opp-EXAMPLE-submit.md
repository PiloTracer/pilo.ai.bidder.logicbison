# Submit sheet: upwork-20261220-erp-sync
Status: In review (2026-12-20) — offer score 98/100 (`send`)
Needs: you submit on Upwork; nothing is sent by Bidder OS

> Reference example — fabricated but plausible. This is the shape of `opportunities/<opp-id>/offers/<offer-id>/submit.md` produced by `@bidder-pipeline run` (step 8), built from `opp-EXAMPLE-offer.md`. In a real project the "Paste from" column cites `offers/<offer-id>/<file>:L<n>`; here it names the sections of the example file. Do not copy into `.work.bidder/`.

## Before you submit

- [ ] The post is still open and unchanged since capture (captured 2026-12-20 09:40; posted 2 h before capture)
- [ ] Platform profile live for `senior-backend` on Upwork (`profiles/platforms/README.md` row `live`)
- [ ] Cost to submit: connects as shown on the job (commonly 6–16, `estimated`; dossier § Costs & fees). Budget left this month: 60 per the profile
- [ ] Fee shown on the proposal screen is the one `pricing.md` checked (10% typical, 15% worst case: the floor holds at both). If Upwork shows a different fee: `@bidder-offer revise upwork-20261220-erp-sync - fee is <n>%`

## Fields, in Upwork's order

| # | Upwork field | Paste from |
|---|--------------|-----------|
| 1 | How do you want to be paid? → **By milestone** | `pricing.md` → recommended option |
| 2 | Milestone 1: "Mismatch audit", $1,200, due week 1 | `pricing.md` → milestone split; description from `deliverables.md` row 1 |
| 3 | Milestone 2: "Sync layer", $3,900, due week 4 | `pricing.md`; `deliverables.md` row 2 |
| 4 | Milestone 3: "Reconciliation + alerts", $1,700, due week 5 | `pricing.md`; `deliverables.md` row 3 |
| 5 | Total: $6,800 (check that Upwork's "you'll receive" line is ≥ the floor arithmetic in `pricing.md`) | `pricing.md` → recommended row |
| 6 | Cover letter | `cover-letter.md` (whole body, 192 words; the first two lines are the preview) |
| 7 | Screening: "How would you handle orders that exist in one system but not the other?" | `screening-answers.md` answer 1 |
| 8 | Screening: "Have you worked with Dynamics NAV before?" | `screening-answers.md` answer 2 |
| 9 | Attachments / work sample (optional) | the NAV connector portfolio item from the Upwork profile, if published. Otherwise leave it empty; never attach unpublished client material |

Not pasted (kept for the conversation): `questions.md` 2–3, the out-of-scope list (send it with the scope confirmation after a reply, T16), `claims-map.md`.

## After you submit

`@bidder-pipeline sent upwork-20261220-erp-sync` records the date. On Upwork you can't message the client on an open post before they reply (playbook T13, `estimated`), so there's no follow-up. Watch for a reply and answer it the same working day (T14).

## Next action

Submit on Upwork, then run `@bidder-pipeline sent upwork-20261220-erp-sync`.
