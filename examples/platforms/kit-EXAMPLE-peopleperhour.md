# Platform kit: peopleperhour / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the fee tiers and the proposal-credit allowance at https://www.peopleperhour.com/static/terms

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/peopleperhour.md`. Shows the two rails on PeoplePerHour — a Project bid and an Offer (Hourlie) — with rate arithmetic under the per-client fee tiers. Evidence paths are illustrative. Do not copy into a project.

## Account type

`personal` → individual freelancer profile. No company/agency seller profile is documented (`unknown`), so a business would be presented through the owner's profile. Profiles are reviewed before you can bid (`estimated`).

## Profile copy (key fields)

- **Job title:** `ERP & Order-Sync Integration Specialist (Python, APIs)`
- **About, first three lines** (shown above "read more"; PeoplePerHour's own advice is to focus on the headline and these lines): "Orders missing between your store and your ERP? I build integrations that retry safely, never duplicate, and report every mismatch. My Dynamics NAV ↔ web-app connector handles 12,000 orders a day with zero data loss."
- **Hourly rate:** $110/h (see arithmetic). Location, languages (English, Spanish — native).

## Rate and net-of-fee arithmetic

The freelancer fee is **per client, on lifetime billing with that client**: 20% → 7.5% → 3.5% (breakpoints differ by source; dossier § Costs & fees). The first job with a new client sits in the 20% tier, so price it for 20%.

| Item | Arithmetic | Floor $85/h |
|------|------------|-------------|
| Hourly rate | $110 × 0.80 = $88.00/h at the 20% tier | ✓ (thin; never go below $106.25) |
| Offer below | $1,200 × 0.80 = $960 ÷ 10 h = $96.00/h | ✓ |
| Repeat client | at 7.5%: $110 × 0.925 = $101.75/h | ✓ |

## Offer (Hourlie) — listing rail

- **Title:** `Order-sync audit: find why orders go missing between your store and ERP`
- **Deliverable:** written audit of one store ↔ ERP flow — every mismatch with its cause, a fix plan with an estimate.
- **Delivery:** 5 days · **Price:** $1,200 · **Add-on:** second flow +$960 (8 h → $96/h net at 20%).
- **Not included:** the fixes themselves (quoted from the audit), ERP-side customisation, mobile apps.
- Built to L1–L10 like a Fiverr gig (`standards/20261220-PLATFORM-PROFILE-STANDARD.md` § Listing standard).

## First proposal — Projects rail (bid motion)

Fictional post: "Shopify stock not matching our Sage system, need someone to sort it, UK business."

> Stock that doesn't match between Shopify and your ERP is usually a timing or mapping problem, and it's fixable. I build store ↔ ERP integrations; my NAV connector moves 12,000 orders a day with zero data loss. I haven't shipped on Sage itself, so step one checks its API access.
>
> Here's how I'd approach it: a 5-day audit ($1,200) that finds every mismatch and its cause, then a fixed-price quote for the fix.
>
> How many SKUs do you have, and how often does stock change?

(85 words — short wins on this rail.) Spend one of the ~15 monthly credits only on a scored, above-floor post (`estimated` allowance).

## Setup checklist (first steps)

- [ ] S1 (required) Submit the profile for review with title, about and rate from `profile-copy.md`
- [ ] S2 (required) Publish the audit Offer from `listings.md`
- [ ] S3 (required) Set alerts for "ERP", "integration", "API" Projects
- [ ] S4 (recommended) Check your remaining proposal credits each month; never spend one on a below-floor post

## Platform traps

- Buyers sometimes treat an Offer as a custom-quote channel: answer with "what the package covers + what the change adds at what price".
- The 20% first-client tier makes small first jobs expensive: shrink the scope, not the rate.

## Next action

None — reference example; nothing to run.
