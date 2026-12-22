# Platform kit: freelancer / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the `estimated` field limits and the current bid allowance at https://www.freelancer.com/feesandcharges

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/freelancer.md`. Shows, in one page, what `@bidder-presence write freelancer personal` and the first `@bidder-offer write` produce on Freelancer.com: account choice, key profile fields, rate arithmetic, a bid in the platform's shape, and the first setup steps. Evidence paths are illustrative. Do not copy into a project.

## Account type

`personal` → an individual account (free accounts belong to an individual; dossier § Account types). No corporate subscription: its features are `unknown`, so there is nothing to plan around yet.

## Profile copy (key fields)

- **Headline** (limit `estimated`): `ERP & Order-Sync Integrations | Python APIs, Zero Data Loss`
- **Summary, first two lines** (keyword-first — the bid card shows the start): "I build and repair the integrations that move orders between your store and your ERP. My Dynamics NAV ↔ web-app connector handles 12,000 orders a day with zero data loss."
- **Skills** (order matters; the slot count depends on membership, `estimated`): ERP Integration · API Development · Python · PostgreSQL · Node.js · Microsoft Dynamics NAV · SAP Business One.
- **Portfolio:** the three publishable proof points, clients described by type only.
- **Exams:** none claimed. Take one ERP/API exam only if it is relevant and you pass it.

## Rate and net-of-fee arithmetic

| Item | Arithmetic | Floor $85/h |
|------|------------|-------------|
| Hourly rate shown | $100/h × (1 − 10% project fee) = $90.00/h | ✓ |
| Fixed bid below | $4,800 × 0.90 = $4,320 net ÷ 48 h estimate = $90.00/h | ✓ |
| Minimum fee check | max($480, $5) = $480 charged when the $4,800 award is accepted (`checked 2026-12-21`); budget the initial fee before starting | — |

Bids are public: competitors see the amount. Price from the posture band, never from other bids or the client's budget.

## First bid (bid motion)

Fictional post: "WooCommerce orders don't reach SAP Business One reliably — about 30 a week go missing. Need a fix and a way to see what failed." Budget shown: $1,500–$3,000.

**Amount:** $4,800 · **Delivery:** 25 days · **Milestones:** shown in the bid text.

> About 30 orders a week going missing between WooCommerce and SAP Business One usually means no retries and no record of what failed. I've built this before: a store ↔ ERP connector that now moves 12,000 orders a day with zero data loss.
>
> Here's how I'd approach it:
> 1. Audit (M1, $1,200, 5 days): find where each missing order stops, with a written list of causes.
> 2. Fix (M2, $2,400, 14 days): retries, duplicate protection, and a daily report of anything that didn't sync.
> 3. Handover (M3, $1,200, 6 days): alerts, runbook, two weeks of support.
>
> My price is above your range because it covers the fix and the reporting, not only a patch. If you'd rather start with the audit alone, M1 stands on its own.
>
> Which SAP Business One version are you on, and is the Service Layer enabled?

(141 words.) The budget is below the band, so the bid says so once and offers M1 as the smaller scope — scope change, not a discount.

## Setup checklist (first steps)

- [ ] S1 (required) Verify email, phone and identity; check Withdraw funds for an eligible PayPal/Payoneer route and its quoted costs; review the award fee and milestone funding before work
- [ ] S2 (required) Paste headline, summary, skills and rate from `profile-copy.md`
- [ ] S3 (required) Add the three portfolio items — why: bid ranking scores profile quality
- [ ] S4 (recommended) Check the free bid allowance (starts at 6/month) and any balance needed for a particular bid — pick a paid tier only if the arithmetic in the operating guide says it pays
- [ ] S5 (recommended) Save searches for "ERP integration", "order sync", "API integration" with email alerts — fresh posts get the first bids

## Platform traps

- Contests: pass by default (dossier § Bidder OS adaptation rules).
- One "No" or negative rating in any category can severely hurt rank — take the first small jobs only where delivery is certain.
- Never lower the public amount to match cheaper bids on the board.

## Next action

None — reference example; nothing to run.
