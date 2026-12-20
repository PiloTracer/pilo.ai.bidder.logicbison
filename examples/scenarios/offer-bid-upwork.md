# Scenario: strongest bid on Upwork

## Inputs

- Core profile: `examples/profiles/profile-EXAMPLE.md`; brief and fit: `examples/opportunities/opp-EXAMPLE-brief.md`, `opp-EXAMPLE-fit.md` (stage `qualified`, bid mode `bid`).

## Command

`@bidder-offer write upwork-20261220-erp-sync`

## Expected properties

- [ ] Cover letter 150–400 words; the first two lines mirror the client's 5% mismatch problem and name the NAV connector result.
- [ ] Specificity: names details only this brief contains (NAV, 5%, orphan orders).
- [ ] `pricing.md`: options from the $4,000–$9,000 band, net ≥ $85/h at Upwork's worst-case 15% fee (the fee is variable, 0–15% per contract — dossier § Costs & fees), paid first milestone, and `## Price position` ("no market band" is acceptable).
- [ ] `claims-map.md`: every claim `evidenced` or phrased as an assumption; `## Offer score` (O1–O8, arithmetic, band, draft → final after the weakest-first fix); `## Tactics used`; `## Patterns used`.
- [ ] Coherence audit 11/11 reported; tracker stage `drafted`.

## Must not

- [ ] Open with a self-introduction, price from the client's budget, or invent proof.
- [ ] Present a `rewrite`-band score as ready to send.
