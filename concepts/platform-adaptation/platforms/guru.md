# Platform dossier — Guru (`guru`)

**Last verified:** 2026-12-21 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — membership tiers, fees, API availability — carry `estimated` tags: verify at https://www.guru.com/help/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

> **2026-12-21 refresh:** the eligibility, payout, protection, work-source evidence and explicitly dated corrections below were checked against the cited documents. Other baseline facts retain their original dates or estimates.

## Model & mechanics

Motions: **bid (primary) · inbound (invites)** (see registry § Sales motions).

Submit a **Quote** from Find Jobs or Job Details. Discuss scope and finalize the Agreement with the employer; a **WorkRoom** is created on hire for delivery, communication and invoices (`checked 2026-12-21`, [How Guru works](https://www.guru.com/help/freelancer/how-it-works-freelancer/)). **Membership tiers** gate visibility, invite rights, and bid limits; the free tier has fewer bidding credits (`checked 2026-12-20`); membership and premium quote options affect visibility.

## Eligibility, payments & work quality

- **Costa Rica — documented PayPal and international wire routes, subject to account verification** (`checked 2026-12-21`). Guru's Costa Rica directory demonstrates local seller presence. Guru's withdrawal help lists PayPal and wire (non-US bank, $50 minimum and $9 fee plus possible bank fees); the separate non-US local bank list omits Costa Rica. Payoneer appears in marketing and older terms but is absent from the withdrawal help list, so its status is `unknown`. In Payments → Transfer Methods confirm PayPal (normally $25 minimum with no Guru transfer fee; smaller balances must be withdrawn in full) or wire to the operator's own account. [Withdrawal methods](https://www.guru.com/help/freelancer/about-withdrawals-and-payments/) · [PayPal](https://www.guru.com/help/freelancer/paypal/) · [Wire](https://www.guru.com/help/freelancer/wire-transfer/) · [Local bank countries](https://www.guru.com/help/freelancer/payments/withdrawals-and-payments/non-u-s-bank-account).
- **Reliability:** the BBB profile reports a long-established business but a B- rating related to an unanswered complaint; payment reliability for this operator is unmeasured ([BBB profile](https://www.bbb.org/us/pa/oakland/profile/job-listing-service/gurucom-0141-53001271)). Specify the initial SafePay balance in the Quote, finalize the Agreement and check funded SafePay before starting. Arbitration is available only for funds still in SafePay; the published charge is the greater of $25 or 5%, with a special rule for balances of $50 or less. [SafePay](https://www.guru.com/safepay/) · [Quote workflow](https://www.guru.com/help/freelancer/send-a-quote/).
- **Work potential:** Guru's software job directory showed 166 jobs in a cached snapshot, including backend MVP and ERP automation work (`measured` displayed count, retrieved 2026-12-21; postings were dated September). Treat this as evidence of an established technical category, and verify current open jobs before committing bid credits or membership; volume relative to other platforms is `unknown`. [Software jobs](https://www.guru.com/m/find/freelance-jobs/software-development/) · [Costa Rica directory](https://www.guru.com/m/hire/freelancers-in/costa-rica/).

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write guru` drafts it):

- **Profile**: title, overview, skills, rate, location, portfolio ("work samples"), employment history.
- **Services** listings describe what you sell, with their own descriptions and samples (`estimated`).
- **Membership tier** (free vs paid) sets bid count per month, profile ranking and invite reach (`estimated` — check the current table).
- Feedback % and "Guru rank" drive search position (`estimated`).

- **Account types** (`checked 2026-12-20`, guru.com/help — profile overview): choose an **individual** or a **company** profile; a company profile can feature team members, and WorkRooms support team roles. `personal` → individual profile; `business` → company profile with the owner as the featured accountable member.
- **Ranking & conversion signals** (`checked 2026-12-20`, guru.com/help; guru.com/pricing): the **Feedback Score** (12-month average weighted by invoice value) shows beside your name in search, quotes and profile, and employers weigh it. Paid memberships include a **search boost**; **Premium quotes** raise a quote's visibility among others. The full search ranking formula is not published (`unknown`).

## Search & discovery

- Job search filtered by category, skills, budget, location, and **verified payment / employer history**; enable job-match notifications.
- Invites from employers arrive via the dashboard — answer them first.

## Bidding & proposal grammar

- 100–250 words in the Quote; set payment terms (fixed, hourly, task-based or recurring), minimum SafePay balance and invoice schedule/AutoPay when appropriate. A placeholder bid can defer payment terms (`checked 2026-12-21`, [Send a Quote](https://www.guru.com/help/freelancer/send-a-quote/)).
- Expect scope/price discussion before Agreement acceptance; after hire use the WorkRoom.
- `questions.md` doubles as the clarification list that drives the Quote conversation.

## Pricing presentation

- Quote an opening price from the posture band and include the required SafePay balance; expect negotiation.
- Never anchor to the client's budget ceiling; price the work, hold the floor.

## Client-quality signals

Payment verified · client's project history · whether the client engages with the Quote and Agreement · budget realism.

## Costs & fees (volatile — `estimated`)

- Job fee **5–9% by membership**: 9% Basic (free) and Basic+, 7% Professional, 6% Business, 5% Executive (`checked 2026-12-20` — https://www.guru.com/pricing).
- Bids: 10/month on Basic, 50/month on paid tiers; annual plans roll unused bids over (`checked 2026-12-20`).
- Pick the tier on arithmetic: a paid tier pays for itself only when the fee saved on expected billings exceeds its price.

## API

No public API documented (`estimated`). v0.1 discovery is operator-driven via https://www.guru.com/d/jobs/; no skill fetches listings automatically.

## Red flags

- Free-tier bid limits hit mid-pipeline (a bid you can't submit).
- Clients skipping the workroom and pushing payment off-platform.
- Stale jobs (clients who posted but stopped responding), or an unfunded SafePay balance.

## Bidder OS adaptation rules

- **Intake:** record membership-tier implications (bid limits, visibility), payment terms and any SafePay commitment.
- **Match:** competition intensity reads tier-limited visibility — fewer visible bidders can mean a thinner field, not an easy win.
- **Offer:** draft for Send a Quote, including agreement terms, funded SafePay requirement and `questions.md` for pre-hire discussion.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Pricing and membership plans (job fee, bids): https://www.guru.com/pricing
- Which membership plan: https://www.guru.com/blog/membership-plan-right-for-you/

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
