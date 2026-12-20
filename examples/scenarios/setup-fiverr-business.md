# Scenario: optimal business profile for Fiverr

## Inputs

- Core profile: `examples/profiles/profile-EXAMPLE.md` saved as `profiles/rivera-integrations/PROFILE.md` with `Kind: business` and public name "Rivera Integrations" (fictional; one accountable person named), Certified.
- Research: `examples/platforms/research-EXAMPLE-fiverr.md` as `profiles/platforms/fiverr/rivera-integrations/research/20261220-erp-integration.md`.

## Command

`@bidder-presence write fiverr business`

## Expected properties

- [ ] Account type from the dossier: Fiverr agency is **by application** — `PLATFORM_PROFILE.md` `Needs:` names the application, and the checklist's first item is applying (or running as a standard seller until admitted); no second seller account.
- [ ] Business voice and the public-name rule; one accountable person named.
- [ ] Gigs only for evidenced capability clusters; each meets L1–L10 (title formula, tiers that differ in deliverables, requirements, not included, FAQ, gallery brief).
- [ ] Every tier, including Basic, clears $85/h net of the ~20% seller fee, arithmetic shown.
- [ ] Research keywords used in titles/tags; price position vs the research band stated as `above` with the reason; Odoo not claimed.
- [ ] Setup score with D8 scored (listing platform) and top 3 fixes.

## Must not

- [ ] Claim an agency account exists before admission.
- [ ] Copy competitor text from the research file.
- [ ] Underprice a tier to "get the first review".
