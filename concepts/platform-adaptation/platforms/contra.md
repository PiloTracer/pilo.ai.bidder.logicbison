# Platform dossier — Contra (`contra`)

**Last verified:** 2026-12-21 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — the commission model, opportunity flow, API availability — carry `estimated` tags: verify at https://help.contra.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

> **2026-12-21 refresh:** the eligibility, payout, protection, work-source evidence and explicitly dated corrections below were checked against the cited documents. Other baseline facts retain their original dates or estimates.

## Model & mechanics

Motions: **inbound (primary) · bid (apply to opportunities) · listing (services)** (see registry § Sales motions).

**Commission-free freelancer earnings** (`checked 2026-12-21`); payment processor, FX and payout-speed fees still affect net proceeds. **No auction**: there is no connects currency and no public bid list. Freelancers may apply to posted opportunities with a short message, but clients mostly **shortlist** freelancers and **converse**; the relationship is the funnel, not a bid round.

## Eligibility, payments & work quality

- **Costa Rica — wallet routes documented, country-specific availability pending** (`checked 2026-12-21`). Contra documents PayPal, Payoneer, bank transfers and other payout methods; its wallet options depend on the country of the operator's ID. Verified Costa Rican profiles and Costa Rican profiles displaying earned amounts and hires are visible, but the linked country-by-method table could not be opened and Costa Rica is absent from the published local-bank fee table. Confirm at Wallet → Add an account with the actual ID country before recommending paid access. Standard payouts add four days of clearance; bank settlement may add time. [Wallet setup](https://help.contra.com/en/articles/9322950-your-contra-wallet) · [Payouts](https://help.contra.com/en/articles/10008642-payouts) · [Country overview](https://client-help.contra.com/en/articles/9708244-payout-options-for-contractors) · [Costa Rican freelancer directory](https://contra.com/discover?locations=Alajuela+Province%EF%BC%8C+Costa+Rica+%28ChIJl8JNYBlRoI8ReYlMoVfuaa8%29&view=people).
- **Reliability:** the company has documented venture backing ([Series A investor](https://www.unusual.vc/contra-powering-the-future-of-independent-work/)). Choose a funded escrow project (fixed, hourly or milestones) for a new client. Contra assists with agreement and disputes but cannot itself decide a contested resolution; invoice/payment-link transactions lack the same project dispute process. [Paid projects](https://help.contra.com/en/articles/9322763-paid-projects) · [Payment and dispute rules](https://contra.com/blog/payments).
- **Work potential:** public featured programming jobs include one-time and ongoing contracts, with sample full-stack projects in the $8k–$15k range (`measured` advertised ranges, 2026-12-21, not awards). A useful portfolio-led and selective application channel. Confirm the feed's availability, job recency and actual eligibility; a featured page does not establish win rate. [Programming opportunities](https://contra.com/featured-jobs/freelance-programming-jobs) · [Application flow](https://help.contra.com/en/articles/9322973-applying-to-jobs-on-contra).

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write contra` drafts it):

- **Profile = portfolio site**: headline, bio, rate (or "starting at"), skills, and **project case studies** (rich media). Case studies are the conversion engine here — each maps to an evidenced proof point.
- **Services** (listing motion): productized offers with price and scope that clients can start directly (`estimated`).
- Social proof: client recommendations/testimonials on Contra — real ones only.
- Contra Pro subscription changes some features (`estimated`).

- **Account types** (`estimated` — Contra's own pages show studios and agencies running profiles and hiring independents; no separate account type documented): `personal` → independent profile (the core of Contra). `business` → a studio profile is common practice; verify at help.contra.com how team/studio profiles work before planning one.
- **Ranking & conversion signals** (`checked 2026-12-20`, contra.com — get discovered; help.contra.com — Top Independent): top-rated profiles are featured on **Discover**; **Work Preferences** help you appear for matching searches; completing the profile checklist improves matching; a claimed custom URL makes the profile easy to share — off-platform sharing is a primary discovery channel. **Top Independent** is invitation-only (profile strength, experience, client recommendations). A discovery score exists but its formula is not published (`unknown`).

## Search & discovery

- Browse **opportunities** (jobs posted by companies) filtered by skills, rate, and remote/location; apply with a short message.
- Inbound messages from profile views and shared portfolio links are the main channel — share the Contra profile link in your other channels.

## Bidding & proposal grammar

- 80–200 words, conversational — this is a message, not a formal proposal.
- The "offer" is a short intro + a genuine question. Follow up once in an existing conversation where the platform permits it.
- Portfolio travels with the profile; lead with the strongest relevant sample.

## Pricing presentation

- Quote **in-conversation**, from the posture band. The walk-away floor is honored — it is the operator's guardrail, and with no auction there is no competitive pressure to bend it.
- Price the work; flexibility offered as scope change.

## Client-quality signals

Whether the company behind the opportunity is identified · how specific the brief is · whether the client actually converses after shortlisting. Anonymous companies reading as recruitment funnels are a negative signal.

## Costs & fees (volatile — `estimated`)

- Contra advertises no freelancer commission; free-plan client payment fees and faster payout fees differ by plan. Pro ($29/month or $199/year when checked 2026-12-21) lifts job-access limits and affects visibility and fees; verify current checkout. Processor fees are separate: PayPal 2%; Payoneer fee descriptions conflict (client help says capped at $3; freelancer fees page says $3 + 1–2% or location-specific flat fees). Use the quoted wallet fee; never assume zero cost. [Plans](https://contra.com/features/payments) · [Fees overview](https://help.contra.com/en/articles/9322934-fees-overview).
- No connects-style bid currency.

## API

No public opportunity API documented (`estimated`). v0.1 discovery is operator-driven via https://contra.com/opportunities; no skill fetches listings automatically.

## Red flags

- Anonymous companies reading as recruitment funnels rather than real projects.
- Conversation stalls after shortlisting (log it in the tracker; don't chase).

## Bidder OS adaptation rules

- **Match:** read competition from applicant count, shortlist size, opportunity freshness and client engagement when shown. Without these signals use the rubric's unknown/partial-credit treatment; absence of a public bid list establishes no competitive advantage.
- **Offer:** generate a conversational application or inbound reply + `questions.md` as the follow-up list. When preparing an agreement include project type, funded milestones or hours, acceptance and payout costs. The package still carries `claims-map.md` and the scope shield internally, even though the client-facing text is short.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Commission-free payments: https://contra.com/commission-free
- How Contra works for independents: https://contra.com/how-it-works/independents
- Client fees (what the client pays): https://client-help.contra.com/en/articles/9708235-understanding-contra-s-fees-as-a-client

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
