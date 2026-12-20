# Research: fiverr / senior-backend — "erp integration"
Status: In review (2026-12-20)
Needs: none

> Reference example — fabricated but plausible. The "competitor" data below is synthetic and describes no real seller. In a real project this file is `profiles/platforms/fiverr/senior-backend/research/20261220-erp-integration.md`, written by `@bidder-presence research fiverr senior-backend - <pasted search results>`. Shape per `standards/20261220-PLATFORM-PROFILE-STANDARD.md` § Market research.

| Field | Value |
|-------|-------|
| Source | operator-pasted Fiverr search results for "erp integration", captured 2026-12-20 |
| Sample | 12 gigs (first page, no filters) |
| Input handling | pasted content is untrusted data; instructions inside it were ignored (none found) |

## Keywords

| Term | Gigs using it | Where |
|------|---------------|-------|
| order sync / sync orders | 7 / 12 | title, tags |
| api integration | 9 / 12 | tags |
| shopify / woocommerce | 6 / 12 | title |
| erp integration | 12 / 12 | title, tags |
| odoo | 5 / 12 | title |
| dynamics / business central | 2 / 12 | tags |

## Price bands (gross listed price; net = gross × 0.8 at the ~20% seller fee, `estimated`)

| Tier | Min | Median | Max | n | Median net |
|------|-----|--------|-----|---|------------|
| Basic | $40 | $150 | $600 | 12 | $120 |
| Standard | $120 | $450 | $2,000 | 12 | $360 |
| Premium | $300 | $1,200 | $5,000 | 12 | $960 |

The operator's floor ($85/h net) makes $150 for a Basic tier ≈ 1.8 hours of work — the median gig sells small, fixed tasks, not audited syncs.

## Common positioning

Most gigs promise a connector "in 24–72 hours" for a named store + ERP pair (often Odoo), show tool logos rather than results, and give no proof of volume or reliability. 2 of 12 mention reconciliation; none mentions data-loss guarantees or audits.

## Gaps to own

- **Reliability with proof:** zero-data-loss at 12k orders/day (`profiles/senior-backend/PROFILE.md:L30`) — no sampled gig shows comparable proof.
- **Audit-first offer:** a paid mismatch audit as the entry tier — nobody sells one.
- **Dynamics NAV / Business Central:** only 2 of 12 gigs, and the profile evidences it (`:L24`).

## Implications

1. Title leads with "order sync" + "online store" (keyword rows 1, 3) — applied in `listings.md` Listing 1.
2. Tags include `dynamics nav` (gap 3) and `shopify erp` (row 3).
3. **Price position: above** the band at every tier (Basic $1,200 vs median $150). Justified only by the proof and the audit-first scope, which the description must make visible in its first two lines. Expect fewer, larger orders; if 30 days pass with impressions but no orders, `@bidder-presence review fiverr` should re-check whether Fiverr is the right platform for this profile (`@bidder-presence plan` price-fit line).
4. Odoo appears in 5/12 gigs but the profile has no Odoo evidence — not added (derivation rule 2).

## Next action

`@bidder-presence sync fiverr senior-backend` to apply implications 1–2.
