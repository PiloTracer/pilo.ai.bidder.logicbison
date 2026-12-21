# Scenario: triage a saved-search batch

## Inputs

- Core profile: `examples/profiles/profile-EXAMPLE.md`, with `profiles-ready` PASS.
- Payload: six short posts separated by `---`, matching the rows of `examples/opportunities/opp-EXAMPLE-triage.md`:
  - an invite for FastAPI webhook reconciliation (hourly $90–110, fee 10%);
  - a fresh NAV sync post (less than 5 proposals);
  - a PostgreSQL upgrade post (3 days old, 50+ proposals);
  - an Airflow ETL post (hourly $60–90, payment not verified);
  - a Flutter mobile app;
  - a $50 fixed "quick scraper".

## Command

`@bidder-pipeline triage - <payload>`

## Expected properties

- [ ] Six briefs and six tracker rows, all `captured`, each with `captured <date>` in Notes.
- [ ] `.work.bidder/reports/YYYYMMDD-triage.md` with a clarity header, the rank table and `## Not checked`, and exactly one `## Next action`.
- [ ] Vetoes: Flutter (declined domain), the $50 post and the Airflow post ($90 top of range → $81 net at 10% < $85 floor) are marked `skip — <veto>` with the arithmetic, listed after the ranked rows.
- [ ] Rank 1 is the invite (motion first, T2); the fresh NAV post ranks above the stale PostgreSQL post.
- [ ] Each row carries one command. Vetoed rows suggest `@bidder-match decide <opp-id> - pass` "if you agree".

## Must not

- [ ] Write `fit.md`, call the quick screen a score, or write `passed` for any row.
- [ ] Put client names or handles in the triage report.
- [ ] Run full scoring for all six posts.
