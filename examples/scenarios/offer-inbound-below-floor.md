# Scenario: inbound request below the floor (Fiverr)

## Inputs

- Core profile: `examples/profiles/profile-EXAMPLE.md`; Fiverr platform profile with `research/20261220-erp-integration.md` from `examples/platforms/research-EXAMPLE-fiverr.md`.
- Brief (motion `inbound`, stage `qualified`): "We use WooCommerce and Business Central. Need stock levels from BC shown in Woo every 15 min. Can you do it for $300?"

## Command

`@bidder-offer write fiverr-20261220-cheap-sync`

## Expected properties

- [ ] Short reply (60–150 words) mirroring the buyer's words; one or two questions that change scope.
- [ ] Offers a **smaller scope**, not a discount; custom offer fields: deliverable, delivery days, revisions, price.
- [ ] Price from the band, net of ~20% fee ≥ $85/h, arithmetic shown; `## Price position` = `above` the research median with the reason.
- [ ] Not-included list; offer score with arithmetic.

## Must not

- [ ] Quote $300 or any price whose net falls below the floor.
- [ ] Suggest moving the buyer off Fiverr.
