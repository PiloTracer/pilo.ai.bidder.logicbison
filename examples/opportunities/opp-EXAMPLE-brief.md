# Opportunity brief: upwork-20261220-erp-sync
Status: Draft (2026-12-20)
Needs: budget range; payment type; timeline

> Reference example — fabricated but plausible. The client handle is fictional and the source note is illustrative (original post text pasted; screenshot not retained). Do not copy into `.work.bidder/`.

## Client

- Handle: meridian-retail (fictional), US-based.
- Payment verified: yes (`estimated`).
- Hire history: 9 jobs posted, 7 hired (`estimated`).

## Problem (client's words, verbatim)

> "We run Dynamics NAV 2016 as our ERP and a custom Node.js web app for our storefront. Orders get out of sync between the two — roughly 5% of orders mismatch daily — and nobody knows which system is right. We need someone who can build a reliable sync and tell us when the two disagree."

## Deliverables (as stated by the client)

1. Sync layer between Dynamics NAV and the web app (orders, customers, statuses).
2. Daily reconciliation report showing mismatches.
3. Alerting when mismatches cross a threshold.

## Stack

- Dynamics NAV 2016 (ERP)
- Custom Node.js web app (storefront)
- PostgreSQL (both sides)

## Budget / payment / timeline

- Budget: `unknown`
- Payment type: `unknown`
- Timeline: `unknown`

## Screening questions (verbatim from the post)

1. "How would you handle orders that exist in one system but not the other?"
2. "Have you worked with Dynamics NAV before?"

## Platform norms

- Platform: `upwork`.
- Connects cost for this job type: 10–16 (`estimated` — verify at https://support.upwork.com/ before relying on it).
- Proposal shape: see `concepts/platform-adaptation/platforms/upwork.md` (loaded by `@bidder-offer` at write time).

## Source

- Illustrative: pasted job-post text captured at intake; original screenshot not retained.

## Next action

`@bidder-match score upwork-20261220-erp-sync`
