# Platform dossier — Upwork (`upwork`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Service fee `checked 2026-12-20`; everything else not live-verified against platform documentation. Volatile facts — fees, connects costs, API availability — carry `estimated` tags: verify at https://support.upwork.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **bid (primary) · inbound (invites) · listing (Project Catalog)** (see registry § Sales motions).

The largest freelance marketplace in the registry. Clients post jobs; freelancers bid. Contracts are **fixed-price** or **hourly**, both payment-protected through escrow. Hourly contracts start as an estimated weekly hours + rate and become billable through Upwork's time tracker. After shortlisting, many clients run a short interview stage. Jobs carry visible metadata: budget range (or none), payment type, client spend, hire rate, connects required.

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write upwork` drafts it):

- **Title** (headline): specific role + niche + outcome, not "Full-stack developer". **Overview**: the first ~2 lines show in search previews — lead with who you help and what result, then proof (`estimated` limit ~5,000 characters, consistent across third-party guides 2026; ~200–250 characters show before "more"). Title `estimated` ≤70 characters (third-party guides disagree: 50–70 — confirm in the editor).
- **Hourly rate** (public): a point inside the posture band; Upwork shows it on every search card.
- **Skills** tags (`estimated` up to 15), **specialized profiles** (`estimated` up to 2 extra, each with its own title/overview/portfolio — map one to each Bidder OS profile), **portfolio** items (each one a proof point with evidence), employment history, languages, certifications actually held.
- **Profile completeness** and **identity verification** affect visibility; an unverified or incomplete profile is a presence gap, not an offer problem.
- **Project Catalog** (listing motion): fixed-scope, 3-tier projects buyers purchase directly — build them like Fiverr gigs.
- **Job Success Score / Top Rated** badges come from completed contracts; new accounts have none (see registry § Cold start). "Rising Talent" may appear for strong new profiles (`estimated`).

- **Account types** (`checked 2026-12-20`, support.upwork.com — profile types; agency vs freelancer): one login can hold a **freelancer** profile, an **agency** profile and a client profile, each with its own contracts, finances and history. `personal` → freelancer profile (+ specialized profiles). `business` → agency profile: it must link the owner's (or business manager's) freelancer profile; each member profile shows that person's own skills, not the agency's. Individual work history does **not** transfer to a new agency, and agency reviews don't transfer back. Agency Basic is free; Agency Plus is paid. Payments on agency contracts go to the agency (third-party source — `estimated`). Small-budget clients often prefer individuals (`assumption`, third-party opinion) — for a solo business, run the agency **and** keep the owner's freelancer profile strong.
- **Ranking & conversion signals** (`checked 2026-12-20`): Upwork does not publish its search weights. Stated inputs: relevance of the profile to the client's query (title, overview, skills), category hiring patterns, work history. **Job Success Score** appears after 2+ contracts with 2+ clients within 24 months; <79% hurts, ≥90% signals strong satisfaction. Completeness and specialization as ranking factors are widely claimed but not confirmed by Upwork (`estimated`). Conversion: the title and the first ~2 overview lines are the search-card preview — client outcome + niche keywords there.

## Search & discovery

- Job search with saved searches per profile: filter by category, **payment verified**, client spend history, hire rate, experience level, fixed vs hourly, budget, proposals count ("Less than 5", "5 to 10"…), and client location. Save one search per Bidder OS profile.
- **Invites** (inbound) arrive from clients who found the profile — treat them first; win rates are typically higher than open bids (`estimated`).
- "Best matches" / "Most recent" feeds; posts older than ~3 days with 50+ proposals are rarely worth connects (`estimated`).

## Bidding & proposal grammar

- Bid = cover letter + bid fields (fixed total, or hourly rate + estimated hours) + optional work sample.
- **Screening questions render verbatim**; each answer is its own field. Never paraphrase the question into something easier.
- The bid list shows a **preview of the first ~2 lines** of each proposal. The first two lines are binding: the client's problem mirrored in their words + the operator's strongest evidence-backed proof point. Everything else may never be read.
- Connects are consumed per bid; some jobs demand more than the common amount.

## Pricing presentation

- Fixed-price jobs → milestone breakdown attached to the bid.
- Hourly jobs → rate + estimated weekly hours; the rate comes from the profile's posture band, floored by the walk-away number.
- Never anchor to the client's budget ceiling; price the work, note flexibility as scope change.

## Client-quality signals

Payment-verified badge · client spend history · hire rate · how specifically the brief names the problem · whether screening questions show real scope knowledge or free-consulting extraction.

## Costs & fees (volatile — `estimated`)

- Connects: commonly 6–16 per bid; some jobs require more (`estimated` — verify at https://support.upwork.com/).
- Freelancer service fee: **variable, 0–15% per contract**, shown before you submit a proposal or accept an offer and fixed for the life of the contract; replaced the flat 10% for contracts formed from ~May 2025 (`checked 2026-12-20` — https://support.upwork.com/hc/en-us/articles/211062538). Read the fee shown on each proposal and record it in `fit.md`; the net must clear the floor.
- Freelancer Plus: optional subscription that lowers some fees (`estimated`).
- Paid boosts (Proposal Boost / featured bids) exist (`estimated`) — never promise their effect in operator-facing material.

## API

GraphQL API + OAuth 2.0; developer-program approval required (`estimated`) — see https://www.upwork.com/developer/. v0.1 discovery is operator-driven: browse https://www.upwork.com/nx/search/jobs/ and hand the post to `@bidder-intake ingest`. No skill fetches listings automatically.

## Red flags

- Hidden budget ("budget: open to discussion") on large-scope jobs.
- NDA requested before scope discussion on sub-$500 jobs.
- Screening questions that extract free consulting ("describe exactly how you'd solve this") used as the hiring filter.
- Reposted jobs with stale requirements.
- Payment-unverified clients on jobs above ~$2k.

## Bidder OS adaptation rules

- **Intake:** extract payment type, budget range, connects shown, and screening questions **verbatim**; note client spend/hire history when the post shows it.
- **Match:** connects cost + bid crowding feed Competition intensity (15%); payment-verified + spend history feed Client quality (10%).
- **Presence:** one Upwork specialized profile per Bidder OS profile; title/overview/portfolio built from that profile's evidence.
- **Offer:** connects cost and the contract's service fee are noted in `fit.md`, never in offer text; first two lines binding; screening answers verbatim-quoted then answered; fixed vs hourly structure per the job.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Freelancer service fee (0–15% per contract, fixed once the contract starts): https://support.upwork.com/hc/en-us/articles/211062538
- How the Job Success Score is calculated: https://support.upwork.com/hc/en-us/articles/38437458199059-How-is-my-Job-Success-Score-calculated
- Job Success insights (your own breakdown): https://support.upwork.com/hc/en-us/articles/32389629156755-Job-Success-insights
- Build a 100% complete profile: https://support.upwork.com/hc/en-us/articles/34924882793107-Build-a-100-complete-profile
- Proposal guidance: https://www.upwork.com/resources/how-to-create-a-proposal-that-wins-jobs · visibility: https://www.upwork.com/resources/why-are-my-proposals-not-being-viewed

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
