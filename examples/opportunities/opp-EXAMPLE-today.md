# Today queue — output of `@bidder-pipeline today`

> Reference example — fabricated but plausible. This is chat output: `today` is read-only and writes no file. Opp-ids are illustrative. The rank order follows `concepts/opportunity-flow/README.md` §5, and dates assume today is 2026-12-23. Do not copy into `.work.bidder/`.

| # | Item | Opp id | Age | Command |
|---|------|--------|-----|---------|
| 1 | Client replied: asks whether the audit can start Monday | upwork-20261220-erp-sync | reply 3 h ago | `@bidder-offer revise upwork-20261220-erp-sync - <their message>` |
| 2 | Call tomorrow 10:00 | malt-20261219-crm-migration | — | `@bidder-offer interview malt-20261219-crm-migration` |
| 3 | Invite not answered yet | upwork-20261220-stripe-webhooks | captured 3 days ago | `@bidder-pipeline continue upwork-20261220-stripe-webhooks` |
| 4 | Drafted, not submitted (`submit.md` ready) | freelancer-20261222-api-gateway | drafted 1 day ago | submit using `submit.md`, then `@bidder-pipeline sent freelancer-20261222-api-gateway` |
| 5 | Follow-up due (submitted 2026-12-20, no reply; follow-ups are normal on Contra — dossier § Bidding & proposal grammar) | contra-20261220-pg-tuning | 3 days | `@bidder-offer followup contra-20261220-pg-tuning` |
| 6 | Captured, not scored | upwork-20261220-pg-upgrade | 3 days, stale | pass it, or `@bidder-pipeline continue upwork-20261220-pg-upgrade` if still open |
| 7 | Source new work: Upwork (live) | — | — | `profiles/platforms/upwork/senior-backend/operating-guide.md` § Finding work → `@bidder-pipeline triage - <posts>` |

captured 2 · qualified 0 · drafted 1 · submitted 4 (1 replied, 1 interview)

No follow-up row for `upwork-20261220-api-docs`: on Upwork you can't message the client on an open post before they reply (playbook T13, `estimated`).

**Next step:** `@bidder-offer revise upwork-20261220-erp-sync - <their message>`
