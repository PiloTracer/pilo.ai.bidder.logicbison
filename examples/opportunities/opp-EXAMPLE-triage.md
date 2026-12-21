# Triage — 2026-12-20 — 6 posts
Status: Draft (2026-12-20)
Needs: pick which to run (default: the top 3)

> Reference example — fabricated but plausible. This is the shape of `.work.bidder/reports/YYYYMMDD-triage.md` produced by `@bidder-pipeline triage`. The profile is `examples/profiles/profile-EXAMPLE.md` (floor $85/h; declined: native mobile apps, unpaid contests, healthcare data). The operator pasted 5 posts from an Upwork saved search plus 1 invite, separated by `---`. Opp-ids are illustrative. Do not copy into `.work.bidder/`.

Quick screen, not a fit score (`concepts/opportunity-flow/README.md` §4). All 6 posts are filed as briefs with stage `captured`. Nothing is `passed` until you decide.

| Rank | Opp id | Platform | Motion | Veto | Signals (+/0/−) | Why | Command |
|------|--------|----------|--------|------|-----------------|-----|---------|
| 1 | upwork-20261220-stripe-webhooks | upwork | inbound | — | motion + · fresh + · bids + · client + · overlap + | invite; FastAPI webhook reconciliation matches an expert capability; hourly $90–110 straddles the floor (net at the 10% fee shown: $81–99), so price at the top of the range | `@bidder-pipeline continue upwork-20261220-stripe-webhooks` |
| 2 | upwork-20261220-erp-sync | upwork | bid | — | fresh + · bids + · client + · overlap + | 2 h old, "Less than 5" proposals; Dynamics NAV sync = the 2023 proof point | `@bidder-pipeline continue upwork-20261220-erp-sync` |
| 3 | upwork-20261220-pg-upgrade | upwork | bid | — | fresh − · bids − · client + · overlap + | strong overlap (140M-row migration), but 3 days old with 50+ proposals (`estimated` staleness hint, dossier § Search & discovery). Run only after 1–2, and check it's still open | `@bidder-pipeline continue upwork-20261220-pg-upgrade` |
| skip — below floor | upwork-20261220-etl-airflow | upwork | bid | below floor net of fee | — | hourly $60–90: the top of the range nets $81 at 10% < $85; also payment not verified, and ML pipelines are `emerging` | `@bidder-match decide upwork-20261220-etl-airflow - pass` (if you agree) |
| skip — declined domain | upwork-20261220-flutter-app | upwork | bid | declined domain: native mobile apps | — | profile constraint | `@bidder-match decide upwork-20261220-flutter-app - pass` (if you agree) |
| skip — below floor | upwork-20261220-scraper-quick | upwork | bid | below floor net of fee | — | $50 fixed → $45 net at 10%, which is under $85/h for any scope over 32 minutes | `@bidder-match decide upwork-20261220-scraper-quick - pass` (if you agree) |

## Not checked

- Connects required: not shown in the pasted text for posts 3–6. Copy it next time (capture card, Upwork).
- Client hire rate: missing for post 4.

## Next action

`@bidder-pipeline continue upwork-20261220-stripe-webhooks`
