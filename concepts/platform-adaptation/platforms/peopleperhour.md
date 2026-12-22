# Platform dossier — PeoplePerHour (`peopleperhour`)

**Last verified:** 2026-12-21 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — fee rates, Hourlies packaging rules, API availability — carry `estimated` tags: verify at https://support.peopleperhour.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

> **2026-12-21 refresh:** the eligibility, payout, protection, work-source evidence and explicitly dated corrections below were checked against the cited documents. Other baseline facts retain their original dates or estimates.

## Model & mechanics

Motions: **bid (Projects) · listing (Hourlies)** (see registry § Sales motions).

UK/EU-focused marketplace with a **dual rail**: **Projects** (bid-based — the client posts a job, freelancers bid) and **Hourlies** (productized, fixed-deliverable packages the freelancer sells off the shelf — no bidding round; the client buys the package directly). One operator profile must serve both rails; they are different sales motions.

## Eligibility, payments & work quality

- **Costa Rica — supported via documented wallet routes, subject to account verification** (`checked 2026-12-21`). Costa Rican freelancers appear on the platform, and the current terms exclude a specified set of locations that do not include Costa Rica. PPH pays out to PayPal, Payoneer or a bank account. In Settings → Payments → Withdrawal Accounts, confirm the provider and account currency; the PPH balance can hold GBP, EUR and USD, and Payoneer withdrawal must match its account currency. Allow about 14 working days for clearance after payment, plus approximately two working days for PPH withdrawal processing. [Withdrawal rules](https://support.peopleperhour.com/hc/en-us/articles/205218447-Withdrawing-Money) · [Payoneer integration](https://support.peopleperhour.com/hc/en-us/articles/205601177-PPH-partners-with-Payoneer) · [CR seller example](https://www.peopleperhour.com/hourlie/be-your-ai-powered-virtual-business-assistant/1146952/auto).
- **Reliability:** the UK company registry lists People Per Hour Ltd as active ([Companies House](https://find-and-update.company-information.service.gov.uk/company/06369697)). An approved profile, a funded deposit and the WorkStream provide the basis for delivery, invoices and eligible disputes. Confirm the funded amount before work; obtain funding for the next stage. Keep all evidence in WorkStream. The terms require responses within one working day and at least two opportunities to revise unsatisfactory deliverables; eligible trusted freelancers may dispute an invoice after rejection, subject to a fee of 10% (minimum £5/€7/$8) and the funded amount ceiling. [Terms §§3, 7, 8](https://www.peopleperhour.com/terms.php).
- **Work potential:** the Technology & Programming page showed 62 projects, 59 marked remote and 7 pre-funded (`measured` snapshot, 2026-12-21). Some remote projects still specify a country or UK hours. As a secondary channel, check relevant above-floor jobs and the full annual subscription commitment before paying; review approval and paid access do not guarantee work. [Programming projects](https://www.peopleperhour.com/freelance-jobs/technology-programming).

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write peopleperhour` drafts it):

- **Profile**: job title, about, skills, hourly rate, portfolio, location, languages. Profiles are reviewed/approved by PPH before you can bid; new applicants select a paid subscription, apply in English with a genuine photo and accurate location (`checked 2026-12-21`, [Manual](https://www.peopleperhour.com/static/manual)).
- **Hourlies / Offers** (listing motion): productized fixed-price packages — title, deliverables, delivery time, price, add-ons. Build one per evidenced capability cluster, like Fiverr gigs.
- **Proposal credits**: the allowance depends on the approved account's subscription or legacy access; additional credits are sold separately (`checked 2026-12-21`).
- Response rate and repeat clients drive "Top Cert"-style badges (`estimated`).

- **Account types** (`checked 2026-12-21`, [Manual](https://www.peopleperhour.com/static/manual)): each user has one personal account and may trade as a sole trader or company (Terms §2). The manual allows a company logo for company registration; specific team-account capabilities remain `unknown`. Verify registration type and never create duplicate accounts. [Terms](https://www.peopleperhour.com/terms.php).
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

- Freelancer service fee, **per buyer, based on lifetime billing**: 20% below £250/$350/€300, 7.5% up to £5,000/$7,000/€6,000, 3.5% above that, excluding VAT (`checked 2026-12-21`, [Manual](https://www.peopleperhour.com/static/manual)). Use the shown fee for the current invoice, conservatively price at 20% for a new buyer.
- Minimum service fee per invoice £1/$1.40/€1.20 excluding VAT; PPH currency conversion 2.5% where applicable (`checked 2026-12-21`, [Manual](https://www.peopleperhour.com/static/manual)). Buyer fees are separate.
- Withdrawal fees in the current terms: PayPal 1.9%; Payoneer £2/$3/€2.50; international bank £19.99/$29.99/€19.99. Matching verified account ownership is required; provider and bank charges may also apply (`checked 2026-12-21`, [Terms §8.2](https://www.peopleperhour.com/terms.php)).
- **New freelancer access: paid PPH Basic or TopAccess**, annual commitment even if paid monthly; cancellation generally takes effect at term end and remaining instalments stay due. Legacy accounts may differ. One standard credit per new proposal; monthly allowance varies by plan, paid credits carry over. Featured proposals use an additional featured credit. Check actual subscription price and credits before committing (`checked 2026-12-21`, [Terms](https://www.peopleperhour.com/terms.php) · [Manual](https://www.peopleperhour.com/static/manual)).

## API

The official manual now documents a v3 API, MCP server and command-line app (`checked 2026-12-21`, [Manual](https://www.peopleperhour.com/static/manual)). Bidder OS discovery remains operator-driven via https://www.peopleperhour.com/freelance-jobs; no skill fetches listings automatically.

## Red flags

- Same-day "quick fix" asks on tiny budgets.
- Custom scope smuggled into a fixed Hourlies package.
- Clients treating Hourlies as a bespoke-quote channel rather than a listed package.

## Bidder OS adaptation rules

- **Intake:** note which rail the opportunity is on (Project vs Hourlie) — it changes the whole offer shape.
- **Match:** client-quality signals are thinner → lean harder on payment-verified + purchase history; competition reads bid crowding on the Projects rail only.
- **Offer:** Projects → short bid + milestone table. Offers/Hourlies → allow the required revision opportunities in scope and price; package-fit answer: if the listed package doesn't cover the ask, say what would be added at what price (scope change, not discount).

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Terms (fees, proposal credits): https://www.peopleperhour.com/static/terms
- Freelancer manual: https://www.peopleperhour.com/static/manual
- How it works: https://www.peopleperhour.com/how-it-works

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
