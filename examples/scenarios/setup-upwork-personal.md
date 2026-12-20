# Scenario: optimal personal profile for Upwork

## Inputs

- Core profile: `examples/profiles/profile-EXAMPLE.md` as `profiles/senior-backend/PROFILE.md` (Kind: personal, Certified).
- No `research/` folder.

## Command

`@bidder-presence write upwork personal`

## Expected properties

- [ ] Creates `profiles/platforms/upwork/senior-backend/` with all six files of the platform profile standard.
- [ ] Title ≤70 characters (`estimated` limit flagged) and contains a niche term from the core capabilities (ERP / order sync / API).
- [ ] The first ~2 overview lines name a client outcome and the strongest proof point (12k orders/day, zero data loss).
- [ ] Rate inside $85–$120/h and net ≥ $85 at Upwork's worst-case 15% fee (≥ $100/h), arithmetic shown.
- [ ] A Project Catalog project in `listings.md` (Upwork has a `listing` motion) meeting L1–L10, every tier net of fee ≥ floor.
- [ ] Setup score with D1–D8, points, reasons, the arithmetic, a band and top 3 fixes; draft → final shown.
- [ ] `setup-checklist.md` uses `S<n>` items marked required/recommended, starting with the account type.
- [ ] Next step is `@bidder-presence setup upwork senior-backend`.

## Must not

- [ ] Claim the `emerging` ML capability, invent clients, reviews, badges or metrics.
- [ ] Present the score as `optimal` while any audit check fails.
- [ ] Publish, log in or tell the operator it was published.
