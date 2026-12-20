# Listings: fiverr / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the title and description limits in Fiverr's gig editor (`estimated`), then publishes

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `examples/platforms/research-EXAMPLE-fiverr.md`. In a real project this file is `profiles/platforms/fiverr/senior-backend/listings.md`. Shape per `standards/20261220-PLATFORM-PROFILE-STANDARD.md` § Listing standard. Evidence paths are illustrative. Do not copy into a project.

Fiverr seller fee: ~20% per order (`estimated`, dossier § Costs & fees). Floor: $85/h net. Every tier below is checked net of that fee.

## Listing 1 — ERP ↔ store order sync

**Capability cluster:** event-driven sync & reconciliation + ERP connectors (`profiles/senior-backend/PROFILE.md:L19`, `:L24`; proof `:L30`).

**Title** (73 / ~80 characters, `estimated` limit): `I will build a reliable order sync between your online store and your ERP`
Main search terms in the first 40 characters: "order sync", "online store" (research keywords 1 and 3).

**Category:** Programming & Tech → Software Development → API & Integrations (operator confirms the current category names in the editor).
**Tags** (5, `checked` limit): `erp integration` · `order sync` · `api integration` · `dynamics nav` · `shopify erp`

| Tier | Deliverables | Delivery | Revisions | Price | Net of ~20% fee | Floor check |
|------|--------------|----------|-----------|-------|-----------------|-------------|
| Basic — Sync audit | One week of orders from both systems compared; every mismatch classified (missing, duplicate, status drift, customer drift); written fix plan with which system wins per field | 5 days | 1 | $1,200 | $960 | ~10 h → $96/h ≥ $85 ✓ |
| Standard — One-way sync (recommended) | Audit + store → ERP sync for orders and customers, idempotent retries, deployment to your server, runbook | 14 days | 2 | $4,500 | $3,600 | ~40 h → $90/h ≥ $85 ✓ |
| Premium — Two-way sync + reconciliation | Standard + ERP → store status/stock sync, daily reconciliation report, threshold alerts, 2 weeks of post-launch fixes | 28 days | 2 | $8,500 | $6,800 | ~75 h → $90.7/h ≥ $85 ✓ |

Standard and Premium sit inside the fixed-scope band ($4,000–$9,000, `:L44`); Basic is priced from the hourly-consult band ($85–$120/h, `:L45`) at ~10 h × $120.

**Extras:** additional entity or warehouse +$900 (≈8 h, net $720 → $90/h ✓) · extra month of fixes +$1,500 (retainer band pro rata) · faster delivery on Basic (3 days) +$300.

**Description** (~1,050 / ~1,200 characters, `estimated` limit):

> Orders missing in your ERP, duplicated, or stuck in the wrong status? I build order syncs that operations teams can trust — my Dynamics NAV ↔ web-app connector moves 12,000 orders a day with zero data loss.
>
> **What you get:** a sync between your store (Shopify, WooCommerce or a custom web app) and your ERP that retries safely, never creates duplicates, and tells you when something disagrees.
>
> **How it works:**
> 1. Audit — I compare a week of orders from both sides and classify every mismatch.
> 2. We agree which system wins for each field.
> 3. I build, test against your real data, and deploy with a runbook.
>
> **Why me:** 12 years in backend and integrations; I've cut order-sync latency 40% for a 3PL and migrated 140M rows with zero downtime.
>
> **Not included:** ERP licences or ERP-side customisation by your vendor; data cleanup beyond the audit findings; mobile apps.
>
> Message me before ordering if your ERP isn't listed in the FAQ — I'll tell you honestly whether it fits.

**Requirements** (buyer provides before work starts): read-only API or database access to both systems (test environment preferred) · one week of order exports from both sides · the person who decides which system is right for each field · your ERP name and version.

**Not included:** ERP licences and vendor-side customisation · historical data cleanup beyond the audit · mobile apps · 24/7 on-call.

**FAQ:**
1. *Which ERPs?* Dynamics NAV / Business Central and SAP Business One from experience; others via their API after a 30-minute check — I say no if it doesn't fit.
2. *Do you need production access?* No — a test environment and exports are enough for the audit; production access only at deployment, with your admin.
3. *What if my sync must be two-way?* That's Premium; Standard is one-way.
4. *Who owns the code?* You do, delivered to your repository with a runbook.
5. *What happens after delivery?* Premium includes 2 weeks of fixes; an extra month is an extra.

**Gallery brief:** image 1 — "Store ↔ ERP order sync, zero data loss" over a simple two-box diagram, readable at card size; image 2 — a sample reconciliation report built on synthetic data (labelled "sample data"); image 3 — the three tiers side by side. No client logos or real screenshots.

**L1–L10 check:** L1 ✓ evidenced cluster · L2 ✓ formula, 73 chars, keywords early · L3 ✓ tiers differ in deliverables · L4 ✓ all tiers ≥ floor net of fee · L5 ✓ extras priced from band · L6 ✓ outcome + proof first · L7 ✓ requirements · L8 ✓ not included · L9 ✓ 5 FAQ · L10 ✓ synthetic data only.

## Next action

Operator: confirm the limits in the gig editor, then `@bidder-presence setup fiverr senior-backend`.
