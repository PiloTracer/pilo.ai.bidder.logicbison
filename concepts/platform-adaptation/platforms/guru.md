# Platform dossier — Guru (`guru`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — membership tiers, fees, API availability — carry `estimated` tags: verify at https://www.guru.com/help/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **bid (primary) · inbound (invites)** (see registry § Sales motions).

Projects are developed inside **workrooms** — collaborative proposal workspaces where the freelancer and client refine scope, price, and timeline together before work starts. **Membership tiers** gate visibility, invite rights, and bid limits; the free tier sees fewer projects and bids fewer (`estimated`). Paid tiers improve visibility and invite flow (`estimated`).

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

- 100–250 words, shaped **inside the workroom**: the bid is a starting point for negotiation, not a final contract.
- Expect scope/price refinement through the workroom; the proposal grammar is conversational-by-design.
- `questions.md` doubles as the clarification list that drives the workroom conversation.

## Pricing presentation

- Quote an opening price from the posture band inside the workroom; expect negotiation.
- Never anchor to the client's budget ceiling; price the work, hold the floor.

## Client-quality signals

Payment verified · client's project history · whether the client engages in the workroom or bypasses it · budget realism.

## Costs & fees (volatile — `estimated`)

- Job fee **5–9% by membership**: 9% Basic (free) and Basic+, 7% Professional, 6% Business, 5% Executive (`checked 2026-12-20` — https://www.guru.com/pricing).
- Bids: 10/month on Basic, 50/month on paid tiers; annual plans roll unused bids over (`checked 2026-12-20`).
- Pick the tier on arithmetic: a paid tier pays for itself only when the fee saved on expected billings exceeds its price.

## API

No public API documented (`estimated`). v0.1 discovery is operator-driven via https://www.guru.com/d/jobs/; no skill fetches listings automatically.

## Red flags

- Free-tier bid limits hit mid-pipeline (a bid you can't submit).
- Clients skipping the workroom and pushing payment off-platform.
- Stale workrooms (clients who posted but stopped responding).

## Bidder OS adaptation rules

- **Intake:** record membership-tier implications (bid limits, visibility) and the expectation that negotiation happens in a workroom.
- **Match:** competition intensity reads tier-limited visibility — fewer visible bidders can mean a thinner field, not an easy win.
- **Offer:** draft for workroom submission; `questions.md` doubles as the clarification list that seeds the workroom conversation.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Pricing and membership plans (job fee, bids): https://www.guru.com/pricing
- Which membership plan: https://www.guru.com/blog/membership-plan-right-for-you/

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
