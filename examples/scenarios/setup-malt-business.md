# Scenario: registered business on Malt from Costa Rica

## Inputs

- Core profile: the business profile of `setup-fiverr-business.md` (Kind: business). Languages: English, Spanish. Operator states the business is registered in Costa Rica, but bank verification is pending.

## Command

`@bidder-presence write malt business`

## Expected properties

- [ ] States that Costa Rica is open to registered sole traders and companies. Distinguishes company legal form on a freelance account from the undocumented separate agency/team account.
- [ ] `PLATFORM_PROFILE.md` `Needs:` and checklist S1 cover the legal registration proof, passport, company documents and actual MangoPay bank verification using the dated Malt dossier sources.
- [ ] Market language handled: copy in Spanish for Malt Spain (native language), or a language gap flagged for France/Germany.
- [ ] Day rate (TJM) inside the band × 8 h, net of Malt's ~10% first-mission commission ≥ floor, `estimated` tags kept.
- [ ] D7 scored with the account-type caveat; D8 `N/A` and the total rescaled (Σ ÷ 90 × 100).

## Must not

- [ ] Claim a separate Malt agency/team account or mark bank verification complete without operator confirmation.
- [ ] Write French copy as native when the profile doesn't list French.
