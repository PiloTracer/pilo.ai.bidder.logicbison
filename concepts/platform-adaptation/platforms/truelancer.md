# Platform dossier — Truelancer (`truelancer`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — fees, budget norms, API availability — carry `estimated` tags: verify at https://support.truelancer.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **bid** (see registry § Sales motions).

India-focused marketplace with a **budget-pressure culture** — price races are common and low budgets paired with professional expectations are the norm. Walk-away floor discipline matters most here; many posts are not worth bidding from.

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write truelancer` drafts it):

- **Profile**: title, about, skills, hourly rate, portfolio, verifications. Keep the rate at the posture band even when the market's posted budgets run low — the profile sets the floor buyers see.
- **Membership plans** change monthly proposal counts and visibility (`estimated`).

- **Account types** (`unknown`, re-checked 2026-12-20 — Truelancer's membership agreement mentions programs for freelancers **and companies**, but no public description of a company/agency seller profile was found; services are sold through the profile and the Buy & Sell service listings): `personal` → freelancer profile. `business` → verify at support.truelancer.com before planning a company presence.
- **Ranking & conversion signals** (`checked 2026-12-20`, truelancer.com/legal/membership-policy): memberships set a monthly proposal allowance and renew automatically (paid fees are not refunded). About 20 free proposals/month on the free tier (`estimated`, third-party). How membership affects search ranking is not published (`unknown`) — spend proposals only on scored, above-floor opportunities.

## Search & discovery

- Project search filtered by skills, budget, and recency. Filter hard on budget: most posts fail the floor here (see adaptation rules).

## Bidding & proposal grammar

- 100–250 words; **value framing over price race** — lead with the outcome and the evidence, never with a discounted number.
- Short, concrete bids; no length padding.

## Pricing presentation

- Price from the posture band; **never** enter a price race or discount to win.
- A below-floor budget is a `@bidder-match decide - pass`, not a lower offer.

## Client-quality signals

**Stricter gating than any other platform here.** Payment-verified status and a realistic budget anchor are near-mandatory before scoring. Unverified-payment clients and below-floor budgets are vetoes, not discount opportunities.

## Costs & fees (volatile — `estimated`)

- Service fee reported **~8–10% by membership** (some sources 3–10%) (`checked 2026-12-20` — third-party only; verify at https://www.truelancer.com/).
- Free accounts: a monthly proposal allowance (reported 20); paid plans and paid proposal credits exist; Truelancer may change these at any time per its membership agreement (`estimated`).

## API

No public API documented (`estimated`). v0.1 discovery is operator-driven via https://www.truelancer.com/freelance-jobs; no skill fetches listings automatically.

## Red flags

- Below-floor budgets presented as "long-term relationship" bait.
- Scope inflation after award (the job grows once you're in).
- Unverified-payment clients on any meaningful scope.

## Bidder OS adaptation rules

- **Match:** client-quality veto is strict — below-floor or unverified payment → veto before scoring (score 0 + a one-line reason). This platform's pass rate is the highest by design.
- **Offer:** only generate offers for posts that pass the veto; lead with value framing, never a discounted price.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Membership agreement (proposal allowance, renewals, refunds): https://www.truelancer.com/legal/membership-policy

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
