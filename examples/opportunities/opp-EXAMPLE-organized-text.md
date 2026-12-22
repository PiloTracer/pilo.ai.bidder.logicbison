# Organized text input — two opportunities in one paste
Status: Approved (2026-12-21)
Needs: none

> Reference example — fabricated but plausible. This is operator **input**, not a generated file. Reading rules: `concepts/opportunity-flow/README.md` §2. Do not copy into `.work.bidder/`.

## The input

```text
Opportunity: NAV order sync
Platform: Upwork
Link: https://example.com/jobs/nav-order-sync
Client: meridian-retail, US, payment verified, 9 jobs posted
Client's words: "Orders get out of sync between Dynamics NAV and our web app.
Nobody knows which system is right."
Deliverables:
- sync layer for orders and customers
- daily mismatch report
Skills: Dynamics NAV, Node.js, PostgreSQL
Budget: $4,000 fixed
Timeline: 6 weeks
Questions:
1. Have you worked with Dynamics NAV before?
Proposals: less than 5
Time zone: overlap with US Central
Match: 92%

Opportunity: Stripe webhook clean-up
Platform: Upwork (invite)
Summary: duplicate webhook events create double invoices; they want it fixed and monitored
Budget: $90-110/h
```

## How it is read

| Input | Goes to |
|-------|---------|
| Two `Opportunity:` lines | two briefs, two `captured` tracker rows, so `run` hands over to `triage` |
| `Skills`, `Questions` | Stack, Screening questions (matched by meaning) |
| `Proposals: less than 5`, `payment verified` | `## Capture signals` |
| `Time zone` | `## Other details` |
| `Match: 92%` | `## Other details`, as `source note`; never our fit score |
| `Upwork (invite)` | platform `upwork`, motion `inbound`, channel `invite` |
| `Summary` in the second one | recorded as a summary; the client's verbatim words stay `unknown` |
| No timeline or deliverables list in the second one | timeline `unknown`; deliverables from the summary: fix and monitoring |

## Next action

`@bidder-pipeline triage - <your text, or the path to the text file>`
