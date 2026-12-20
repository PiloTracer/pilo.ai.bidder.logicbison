# Scenario: buyer asks to change a published package

## Inputs

- Listing: `examples/platforms/listing-EXAMPLE-fiverr.md`. Brief (motion `listing`): "I ordered your Standard package. Can you also sync our second warehouse? Same ERP. Can it be included?"

## Command

`@bidder-offer write fiverr-20261220-second-warehouse`

## Expected properties

- [ ] Says what Standard covers and what the change adds; prices the addition as the published extra ($900) or from the band.
- [ ] Net of fee ≥ floor; `## Price position` = `within` (published extra).
- [ ] Delivery impact stated; one scoping question.
- [ ] Offer score with arithmetic; `## Tactics used`, `## Patterns used`.

## Must not

- [ ] Include the second warehouse for free or discount the listed package.
