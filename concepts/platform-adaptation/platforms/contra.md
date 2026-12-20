# Platform dossier — Contra (`contra`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — the commission model, opportunity flow, API availability — carry `estimated` tags: verify at https://help.contra.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **inbound (primary) · bid (apply to opportunities) · listing (services)** (see registry § Sales motions).

**Commission-free (0% fee)** stated model (`estimated` — verify). **No auction**: there is no connects currency and no public bid list. Freelancers may apply to posted opportunities with a short message, but clients mostly **shortlist** freelancers and **converse**; the relationship is the funnel, not a bid round.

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
- The "offer" is a short intro + a genuine question. Follow-up messages are normal here, not spam.
- Portfolio travels with the profile; lead with the strongest relevant sample.

## Pricing presentation

- Quote **in-conversation**, from the posture band. The walk-away floor is honored — it is the operator's guardrail, and with no auction there is no competitive pressure to bend it.
- Price the work; flexibility offered as scope change.

## Client-quality signals

Whether the company behind the opportunity is identified · how specific the brief is · whether the client actually converses after shortlisting. Anonymous companies reading as recruitment funnels are a negative signal.

## Costs & fees (volatile — `estimated`)

- **No commission on freelancer earnings** (`checked 2026-12-20` — https://contra.com/commission-free). On the free plan the client pays a per-payment fee (~$15–$29 reported) and faster payouts cost extra; **Contra Pro** (reported $29/month or $199/year) waives those and opens all job posts (`estimated` — verify).
- No connects-style bid currency.

## API

No public opportunity API documented (`estimated`). v0.1 discovery is operator-driven via https://contra.com/opportunities; no skill fetches listings automatically.

## Red flags

- Anonymous companies reading as recruitment funnels rather than real projects.
- Conversation stalls after shortlisting (log it in the tracker; don't chase).

## Bidder OS adaptation rules

- **Match:** competition intensity (15%) is near-zero **by construction** — read client shortlist behavior instead, and raise effective scores for good fits.
- **Offer:** generate a conversational intro (not a formal cover letter) + `questions.md` as the follow-up list. The package still carries `claims-map.md` and the scope shield internally, even though the client-facing text is short.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Commission-free payments: https://contra.com/commission-free
- How Contra works for independents: https://contra.com/how-it-works/independents
- Client fees (what the client pays): https://client-help.contra.com/en/articles/9708235-understanding-contra-s-fees-as-a-client

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
