# Inbound offers: three platforms, one profile
Status: In review (2026-12-20)
Needs: operator approval, then manual sending on each platform

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md`. Shows the `inbound` motion of `skills/bidder-offer/skill.md` § write: a short client-facing reply plus the quote in the platform's structure, with price position and offer score. In a real project each is a package under `opportunities/<opp-id>/offers/<offer-id>/`; only the client-facing text, `pricing.md` and the score are shown here. Client names are fictional. Do not copy into a project.

## A. Upwork invite — `upwork-20261220-wms-webhooks`

**Client's invite (excerpt):** "Our warehouse system sends webhooks to our Node backend and we lose some of them during peaks. Can you look at this? Budget ~$1,500."

### cover-letter.md (reply to invite, 103 words)

> Losing webhooks at peak is almost always one of three things: the endpoint doing too much work before it answers, no retry on the sender, or no dedupe on yours. I've fixed this pattern before — an order sync that now handles 12k orders a day with zero data loss.
>
> Here's how I'd start: a paid 2-day diagnosis ($960, ~8 h) — I'll read the logs from your last peak, find where events drop, and hand you a fix plan. If you want me to build the fix, I'll quote it from that plan.
>
> Do you still have logs from the last peak?

### pricing.md

| Item | Gross | Upwork fee (0–15%, worst case 15%) | Net | Floor check |
|------|-------|-------------------------------------|-----|-------------|
| Diagnosis, fixed, ~8 h | $960 | $144 | $816 | $102/h ≥ $85 ✓ |

**Price position:** no market band — priced from posture only (hourly-consult band $85–$120/h, `PROFILE.md:L45`). The client's "~$1,500" is not the anchor; the diagnosis is priced on its own and the fix is quoted later.

### Offer score

| # | Dimension | Weight | Points | Reason |
|---|-----------|--------|--------|--------|
| O1 | Opening | 15 | 5 | client's problem in their words + the most relevant result (`cover-letter.md:L1`) |
| O2 | Specificity | 15 | 4 | names peaks, webhooks, Node; could name their WMS if the invite had |
| O3 | Proof fit | 15 | 4 | order-sync proof is adjacent (sync, not webhooks) — stated as a pattern, not a claim |
| O4 | Plan & scope | 15 | 4 | diagnosis deliverable clear; fix left to a later quote |
| O5 | Price & options | 10 | 5 | paid first step (T10), floor shown, position stated |
| O6 | Questions & next step | 10 | 5 | one question that changes the work |
| O7 | Platform fit | 10 | 5 | short invite reply (motion `inbound`) |
| O8 | Voice | 10 | 5 | voice rules; AI-artifact scan: no findings |

Score = 15×5/5 + 15×4/5 + 15×4/5 + 15×4/5 + 10 + 10 + 10 + 10 = 15 + 12 + 12 + 12 + 40 = **91 / 100 — `send`**.

## B. Fiverr message → custom offer — `fiverr-20261220-woo-nav`

**Buyer's message (excerpt):** "Saw your gig. We use WooCommerce and Business Central. Need stock levels from BC shown in Woo every 15 min. Can you do it for $300?"

### cover-letter.md (reply + custom offer description, 78 words)

> Stock from Business Central into WooCommerce every 15 minutes — yes, that's a one-way sync I've built before (NAV, BC's predecessor, at 12k orders a day).
>
> $300 won't cover it done properly, but here's a smaller version that fits a tight budget: stock only, one warehouse, one store, with a log of every update. That's the custom offer below.
>
> Not included: orders, prices, multiple warehouses.
>
> Which BC version are you on, and do you have API access enabled?

### pricing.md (custom offer fields)

| Field | Value |
|-------|-------|
| Deliverable | BC → WooCommerce stock sync, one warehouse, 15-min schedule, update log, deployment + runbook |
| Delivery | 10 days |
| Revisions | 1 |
| Price | $2,160 (hourly-consult band, `PROFILE.md:L45`: ~18 h × $120) |
| Net of ~20% fee | $1,728 → ~18 h → $96/h ≥ $85 ✓ |

**Price position:** above — research band Standard median $450 (`research/20261220-erp-integration.md`, 2026-12-20, n=12). Reason visible to the buyer: a reduced scope instead of a discount, plus proof from a named ERP family. The buyer's $300 is below the floor for any useful sync → offer the smaller scope, never the discount (offer standard § Pricing rules).

Offer score: 84 / 100 — `send after the top fix` (top fix: O3 — add the BC-specific detail from the evidence file once the buyer confirms the version).

## C. Malt quote request (Spanish market) — `malt-20261220-tienda-erp`

**Client's request (excerpt, ES):** "Buscamos a alguien para conectar nuestra tienda online con SAP Business One. Unas 4–6 semanas."

### cover-letter.md (first reply, in the client’s language, 72 words)

> Hola, gracias por escribir. Conectar la tienda con SAP Business One es justo el tipo de proyecto que hago: mi último conector mueve 12.000 pedidos al día sin pérdida de datos.
>
> Propongo empezar con una auditoría de 5 días para definir qué sistema manda en cada campo, y después construir la sincronización por fases dentro de sus 4–6 semanas.
>
> ¿Qué plataforma usa la tienda, y tienen un entorno de pruebas de SAP?

### pricing.md (Malt quote)

| Line | Days | Day rate (TJM) | Total |
|------|------|----------------|-------|
| Audit and field-ownership map | 5 | €800 | €4,000 |
| Sync build — quoted after the audit | — | €800 | — |

Floor check (illustrative rate 1 EUR = 1.08 USD; the operator states the real rate): €800 × 1.08 = $864/day; Malt commission ~10% first mission (`estimated`) → $777.60 net / 8 h = **$97.20/h ≥ $85 ✓**.

**Price position:** no market band — priced from posture only (hourly band × 8 h). Next improvement: `@bidder-presence research malt senior-backend - <pasted Malt search results>`.

Offer score: 88 / 100 — `send`.

## Next action

None — reference only; nothing to run.
