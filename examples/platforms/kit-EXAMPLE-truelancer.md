# Platform kit: truelancer / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the service fee and proposal allowance on Truelancer's fee page (third-party figures only so far; https://www.truelancer.com/legal/membership-policy)

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/truelancer.md`. Shows a Truelancer profile, fee arithmetic at the worst reported rate, a value-framed bid, and how often the floor turns posts into passes. Evidence paths are illustrative. Do not copy into a project.

## Account type

`personal` → freelancer profile. A company presence is `unknown` (the membership agreement mentions programs for companies, but no company seller profile is described).

## Profile copy (key fields)

- **Title:** `ERP & API Integration Engineer | Order Sync With Zero Data Loss`
- **About, first lines:** "I build and repair integrations between stores and ERPs. My Dynamics NAV ↔ web-app connector handles 12,000 orders a day with zero data loss."
- **Hourly rate:** $100/h — kept at the posture band even where posted budgets run low; the profile sets the floor buyers see.

## Rate and net-of-fee arithmetic

The service fee is reported at ~8–10% by membership (some sources 3–10%; `estimated`). Price at the worst case, 10%.

| Item | Arithmetic | Floor $85/h |
|------|------------|-------------|
| Hourly rate | $100 × 0.90 = $90.00/h | ✓ |
| Fixed bid below | $4,500 × 0.90 = $4,050 ÷ 45 h = $90.00/h | ✓ |

## Expect many passes

Many posts here budget far below the floor. Score each one; a below-floor budget is `@bidder-match decide <opp-id> - pass`, never a lower bid. Spend the ~20 monthly proposals (`estimated`) only on scored, above-floor posts.

## First bid (bid motion)

Fictional post: "Our Magento store and Odoo ERP show different order statuses. Need a developer to fix the sync. Budget: $2,000–$5,000."

> Different order statuses between your store and ERP usually come from one-way updates and no reconciliation. I build syncs that fix exactly that: my connector moves 12,000 orders a day with zero data loss. I haven't shipped on Odoo itself, so the first milestone checks its API access.
>
> Here's how I'd approach it: a diagnosis of every status mismatch, a two-way status sync with duplicate protection, and a daily report of anything that disagrees.
>
> $4,500 fixed, three milestones, about four weeks. Which Odoo version do you run?

(87 words.) Value first, evidence second, price last — no price race.

## Setup checklist (first steps)

- [ ] S1 (required) Complete verifications; paste title, about and rate
- [ ] S2 (required) Add the three portfolio items
- [ ] S3 (recommended) Read the membership agreement before paying: plans renew automatically and fees are not refunded

## Next action

None — reference example; nothing to run.
