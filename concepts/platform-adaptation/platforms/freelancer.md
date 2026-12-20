# Platform dossier — Freelancer (`freelancer`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — fees, subscription tiers, API availability — carry `estimated` tags: verify at https://www.freelancer.com/support before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **bid (primary; contests secondary)** (see registry § Sales motions).

Projects are structured as **milestones**: the client posts a project, freelancers bid, and the awarded project advances milestone by milestone. Bids are submitted on a **public bid board** — bid amount and delivery time are first-class fields visible to the client and to every other bidder. Separately, **contests** exist: the client posts spec work, freelancers submit unsolicited solutions, and one winner takes the prize (unpaid until won).

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write freelancer` drafts it):

- **Headline** + **summary** (keyword-first), **hourly rate** (public), **skills** (`estimated` limit depends on membership tier), **portfolio**, education, certifications actually held.
- **Verifications**: email, phone, payment, identity ("KYC") badges raise trust and are visible on every bid (`estimated`).
- **Freelancer exams/certifications** (paid, platform-run) add badges — optional; never claim one not passed.
- **Verified by Freelancer** badge: identity (KYC) approval and email verification (`estimated`, freelancer.com community articles). **Preferred Freelancer Program**: reported entry criteria — top 3% ranking in at least one skill, Plus membership or above, and ≥80% on the program's service-agreement exam; Trust Score weighs heavily (`estimated` — community article may be dated; see § Official resources).
- Bid quota per month depends on membership (free tier limited, `estimated`); paid memberships also add skills slots.
- No reviews yet → bid on small, fast projects first; the public review count drives later awards.

- **Account types** (`checked 2026-12-20`, freelancer.com/about/terms): free accounts belong to an **individual**; a business or company name may be shown on the account, but the agreement stays with the individual. A company may hold a **corporate account** under a paid corporate subscription (features not documented publicly — `unknown`, verify before choosing). `personal` → individual account; `business` → company name on the owner's account unless the corporate plan is confirmed.
- **Ranking & conversion signals** (`checked 2026-12-20`, Freelancer.com bid ranking guide): bids are ranked per project for each employer and shown by bid rank by default; employers see ~8 bids per page. Profiles are scored for quality (paid members are scored first), and ratings in **every** category matter — one negative can severely hurt rank. Repeat-hire rate feeds reputation. Bid amount and response time as factors are third-party claims (`estimated`). Conversion: get into the first page of bids — complete profile, skill exams relevant to the niche, fast bids on fresh posts.

## Search & discovery

- Project search filtered by your **skills** (the feed only shows projects matching selected skills — choose them deliberately), project type (fixed/hourly), budget, client country, and **"verified payment"**.
- Turn on notifications for new projects in your skills: early bids get read; bid #80 rarely does.
- Contests listing is separate — see the match rule below.

## Bidding & proposal grammar

- Bid = amount + delivery time + cover letter; all three render on the public board.
- Because the board is public, **price is public** — competitors see it. Outcome framing beats feature lists: what the client gets, by when.
- Milestone structure is expected: the bid should preview how the work splits.

## Pricing presentation

- **Milestone table mandatory** in the offer package: deliverable · payment · acceptance criteria per milestone.
- Bid amount never below the profile's walk-away floor; price from the posture band, never from the client's budget ceiling.
- Flexibility offered as scope change, not discount.

## Client-quality signals

Payment verified · client's awarded-project history · rating · whether the post is a project or a contest · milestone structure that pays sensibly against delivery.

## Costs & fees (volatile — `estimated`)

- Project fee: **10% of each payment, minimum $5** on fixed-price and hourly; paid memberships reduce the fixed-price fee (reported ~3–5%) but not hourly (`checked 2026-12-20` — https://www.freelancer.com/feesandcharges; tier numbers vary by source).
- Bids: free accounts get a small monthly allowance (reported 6/month) and need a minimum account balance to bid; paid tiers raise it (Basic ~50/month) (`checked 2026-12-20`, `estimated` counts).
- Client fee is separate (~3%) and not your cost.

## API

REST API v4 with public developer docs — the most open of the registry's platforms (`estimated`) — see https://developer.freelancer.com/. v0.1 discovery is operator-driven via https://www.freelancer.com/jobs/; no skill fetches listings automatically.

## Red flags

- Budget-pressure posts ("budget: $30–50" for professional scope).
- Contests used as free-labor pipelines.
- "Test task" asks before award that are unpaid and unscoped.
- Milestone structures that front-load all payment against late delivery.

## Bidder OS adaptation rules

- **Intake:** note the milestone structure and the visible bid fields (amount + timeline are public).
- **Match:** **contests = pass by default** — operator opt-in only as a deliberate portfolio play; competition intensity reads bid-board crowding.
- **Offer:** milestone table mandatory; outcome framing; bid amount never below the floor; public-board awareness — never price against the client's ceiling.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- Fees and charges (bids, project fee, memberships): https://www.freelancer.com/feesandcharges
- Preferred Freelancer Program: https://www.freelancer.com/support/general/what-are-preferred-freelancers
- Bid ranking guide: https://www.freelancer.com/community/articles/the-freelancer-com-bid-ranking-guide
- Editing your skills list: https://www.freelancer.com/support/Profile/how-to-edit-your-list-of-skills

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
