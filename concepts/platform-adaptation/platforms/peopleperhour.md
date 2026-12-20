# Platform dossier — PeoplePerHour (`peopleperhour`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — fee rates, Hourlies packaging rules, API availability — carry `estimated` tags: verify at https://support.peopleperhour.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **bid (Projects) · listing (Hourlies)** (see registry § Sales motions).

UK/EU-focused marketplace with a **dual rail**: **Projects** (bid-based — the client posts a job, freelancers bid) and **Hourlies** (productized, fixed-deliverable packages the freelancer sells off the shelf — no bidding round; the client buys the package directly). One operator profile must serve both rails; they are different sales motions.

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write peopleperhour` drafts it):

- **Profile**: job title, about, skills, hourly rate, portfolio, location, languages. Profiles are reviewed/approved by PPH before you can bid (`estimated`).
- **Hourlies / Offers** (listing motion): productized fixed-price packages — title, deliverables, delivery time, price, add-ons. Build one per evidenced capability cluster, like Fiverr gigs.
- **Proposal credits**: a monthly free allowance of proposals; extra credits cost money (`estimated`).
- Response rate and repeat clients drive "Top Cert"-style badges (`estimated`).

- **Account types** (`checked 2026-12-20`, re-checked 2026-12-20 — still no agency/company seller account in PeoplePerHour's public pages or guides): profiles are individual freelancer profiles (`personal`). `business` → `unknown`: verify at support.peopleperhour.com whether a company/agency profile exists; until then present the business through the owner's profile.
- **Ranking & conversion signals** (`checked 2026-12-20`, peopleperhour.com guides): a **CERT** level shown on the profile is PeoplePerHour's ranking of freelancers (raise it through completed, well-rated work — exact criteria `unknown`). PeoplePerHour's own advice: fill the profile completely and focus on the headline and **first three lines** (shown above "read more"). A paid featured-profile upgrade exists (`estimated`, third-party). Proposals are ranked for buyers (mechanics not published).

## Search & discovery

- Project search filtered by category, budget, fixed/hourly, and recency; set email alerts.
- Hourlies are found through buyer search — no action beyond keeping them sharp and answering messages fast.

## Bidding & proposal grammar

- Projects rail: 100–250 words; short, concrete bids win — this market rewards speed and clarity over length.
- Hourlies rail: no bid; the package itself (deliverable + price + turnaround) is the pitch. Productize small scopes into a named package.
- Fast, short responses are expected; a slow, long reply reads as disengagement.

## Pricing presentation

- Productize small scopes: state deliverable + price + turnaround in the first paragraph.
- Price from the profile's posture band; flexibility offered as scope change, not discount.
- The Hourlies package price is a listed price, not a negotiation opening.

## Client-quality signals

Payment verified · client's project/buy history · rating · budget realism. Client-quality signals run **thinner** than Upwork's here — lean harder on payment-verified status and purchase history before scoring.

## Costs & fees (volatile — `estimated`)

- Freelancer service fee, **per client, on lifetime billing with that client**: 20% → 7.5% → 3.5% as billing grows (`checked 2026-12-20`; the breakpoints differ by source — £250/£500 and £5,000/£10,000 — verify at https://support.peopleperhour.com/). The first small job with a new client carries the 20% rate: price it accordingly.
- Minimum fee per invoice exists (£1–£2.50 reported, `estimated`). Buyer fee charged separately.
- Proposal credits: **15 free per month**, reset monthly; extra credits sold in packs; a high-value job can cost more than one credit (3 reported). Featuring an Offer costs a fee (£9.95 reported) (`estimated` — third-party reviews; the terms page is the authority).

## API

No public API documented (`estimated`). v0.1 discovery is operator-driven via https://www.peopleperhour.com/freelance-jobs; no skill fetches listings automatically.

## Red flags

- Same-day "quick fix" asks on tiny budgets.
- Custom scope smuggled into a fixed Hourlies package.
- Clients treating Hourlies as a bespoke-quote channel rather than a listed package.

## Bidder OS adaptation rules

- **Intake:** note which rail the opportunity is on (Project vs Hourlie) — it changes the whole offer shape.
- **Match:** client-quality signals are thinner → lean harder on payment-verified + purchase history; competition reads bid crowding on the Projects rail only.
- **Offer:** Projects → short bid + milestone table. Hourlies → package-fit answer: if the listed package doesn't cover the ask, say what would be added at what price (scope change, not discount).

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Terms (fees, proposal credits): https://www.peopleperhour.com/static/terms
- Freelancer manual: https://www.peopleperhour.com/static/manual
- How it works: https://www.peopleperhour.com/how-it-works

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
