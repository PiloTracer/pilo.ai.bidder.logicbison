# Platform dossier — Workana (`workana`)

**Last verified:** 2026-12-20 — re-check every dated fact when this is more than 90 days old (`scripts/framework-verify.sh` warns).

> **Knowledge base as of 2026-12-20.** Fees `checked 2026-12-20` by web search (sources noted inline); the rest not live-verified against platform documentation. Volatile facts — commission rates, bid-currency mechanics — carry `estimated` tags: verify at https://help.workana.com/ before relying on them. Dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override this dossier. Registry: `concepts/platform-adaptation/README.md`.

## Model & mechanics

Motions: **bid** (see registry § Sales motions).

LATAM-focused marketplace. Posts appear in **Spanish, Portuguese, or English**; clients post projects and freelancers bid. Budget culture runs lower than Upwork's — many small-to-mid projects, price-sensitive clients. No connects-style bid currency is documented (`estimated`).

## Platform profile & listings

What must be live before the first offer (`@bidder-presence write workana` drafts it):

- **Title**, **profile description** in the target market's language (ES or PT; EN only for EN-language clients), **hourly rate**, **skills**, **portfolio**, profile photo, identity verification.
- **Level / plans**: Workana uses freelancer levels and optional paid plans that change visible bid limits and fees (`estimated` — check the current plan table).
- Profile completeness affects visibility in search and which projects you can bid on (`estimated`).
- A profile in a language outside the operator's native list is a bridge — say so in the voice section, never fake fluency.

- **Account types** (`estimated` — agency profiles appear as a separate category in Workana search filters per third-party tooling; no official guide found): `personal` → freelancer profile. `business` → agency profile likely available — verify at help.workana.com before choosing. Profiles are approved by Workana curators before clients see them (paid Priority Moderation speeds this, `checked 2026-12-20`).
- **Ranking & conversion signals** (`checked 2026-12-20`, help.workana.com — badges; levels): a **level system** (badges; TOP 100 for the top of Workana's ranking) — the level also caps how many projects you can run at once and grows with completed projects and achievements. Paid plans add categories, skills and certifications to the profile, which widens the searches you appear in (older Workana blog — `estimated`). How internal search orders freelancers is not published (`unknown`). Write in the client's language (ES/PT).

## Search & discovery

- Project listing filtered by category, skills, language, budget, and date; set alerts for your skills.
- Many posts are in ES/PT — filter by language you can deliver in.
- Bid early on new posts; Workana shows how many proposals a project has received.

## Bidding & proposal grammar

- **Bid in the job's language.** An English-only bid on an ES/PT post loses to local competitors before anyone reads it.
- Keep the client's words verbatim; carry a translation note **beside** the quote — never translate the client's words away.
- 120–300 words; direct, concrete, no boilerplate.

## Pricing presentation

- Fixed or milestone per project; price from the profile's posture band.
- Lower-budget culture means **floor discipline matters most**: a below-floor job is `@bidder-match decide - pass`, not a discounted offer.
- Flexibility offered as scope change, priced from the band.

## Client-quality signals

Payment verified · project award history · language consistency (sloppy mixed-language posts often signal low-quality briefs) · budget realism against the stated scope.

## Costs & fees (volatile — `estimated`)

- Commission **per client, by what that client has paid you**: ~20% at the start, 10% once the client has paid you >$300, 5% above $3,000 (`checked 2026-12-20` — https://help.workana.com/hc/en-us/articles/360040846094; the starting band is reported differently by source).
- Bids use **connects**; optional paid plans add weekly connects (not cumulative) and don't cut commission (`checked 2026-12-20`). The free plan includes **6 connects a week** (Workana blog); the Explorer plan is presented at about US$1 a day (`checked 2026-12-20 (search)`, help.workana.com).
- A 4.5% fee exists; sources disagree whether client or freelancer pays it (`estimated` — verify).

## API

No public API documented (`estimated`). v0.1 discovery is operator-driven via https://www.workana.com/jobs; no skill fetches listings automatically.

## Red flags

- Very low budgets paired with professional expectations.
- Push to move off-platform early.
- Language/budget/scope mismatch (English post expecting LATAM-local rates, or vice versa).

## Bidder OS adaptation rules

- **Intake:** record the **job language** as a critical field — keep the verbatim quote plus a translation note beside it.
- **Match:** weigh budget/timeline fit against the lower-budget culture; below-floor = veto before scoring.
- **Offer:** generate in the job's language using the profile's voice section. If the job language is **outside the profile's native language list**, flag it as a bridge/gap in `fit.md` — never fake native fluency.

## Official resources

> Facts tagged `checked 2026-12-20 (search)` were read from search-engine summaries of the official page, not the full page. Re-read the page before relying on an exact number; where sources conflict the fact stays `estimated` or `unknown`.

- What Workana costs (commission, plans): https://help.workana.com/hc/en-us/articles/360040846094 (ES: https://help.workana.com/hc/es/articles/360040846094)

## Next action

None — reference dossier. Dated overrides live in a consumer project's `reference/PLATFORM_NOTES.md`; `@bidder-review monthly` proposes new entries from win/loss evidence.
