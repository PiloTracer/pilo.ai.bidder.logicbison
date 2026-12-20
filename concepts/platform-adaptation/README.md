# Platform adaptation — registry

Reference knowledge that shapes the **shape** of an offer and of the operator's public presence. Offer content is profile-driven; its **shape** is platform-driven. Baseline norms live here; dated entries in a consumer project's `reference/PLATFORM_NOTES.md` override them.

> **Verification policy.** Norms below are the framework's knowledge base as of **2026-12-20**. Most were **not** re-verified against live documentation. Exceptions, checked by web search on 2026-12-20 and marked `checked 2026-12-20` in their dossiers: the freelancer-side fee structure of all 10 platforms, Fiverr Briefs, Malt's quote flow, and — for every platform — the **Account types** (personal vs business/agency) and **Ranking & conversion signals** lines in § Platform profile & listings. Where a platform publishes nothing, those lines say `unknown — verify` instead of guessing. Several fee facts rest on third-party sources that disagree; the dossier says so where it matters. Every volatile fact (fees, bid currencies, tiers, API availability) carries an `estimated` tag — verify at the platform's documentation URL before relying on it. `@bidder-review monthly` promotes observed norms into dated `reference/PLATFORM_NOTES.md` entries.

## Sales motions (read this first)

Platforms don't all work as an auction. How work reaches the operator decides what "making an offer" means, and what must be in place *before* any offer is possible.

| Motion | How the client finds you | What the operator produces | Prerequisite on the platform |
|--------|--------------------------|----------------------------|------------------------------|
| `bid` | Client posts a job; freelancers propose | Proposal package (`@bidder-offer write`) | Live, complete platform profile (`@bidder-presence`) |
| `inbound` | Client finds your profile, invites you, or messages / requests a quote | Reply + quote (`@bidder-offer write`, inbound shape) | Profile that ranks and converts — the profile **is** the pitch |
| `listing` | Client buys a productized package you published (gig, Hourlie, catalog project, service) | The listing itself (`@bidder-presence write`) + custom offers when a buyer asks for changes | Published listing(s) |

A platform can run several motions. The opp's motion is recorded at intake; it selects the offer shape.

## Registry (canonical)

Slugs are canonical: opp-ids, tracker rows, presence records, and `reference/PLATFORM_NOTES.md` use them. Order: approximate suitability for software/technical projects.

| # | Platform | Slug | Motions (primary first) | Listings / entry URL | Docs URL | Software-dev fit |
|---|----------|------|-------------------------|----------------------|----------|------------------|
| 1 | Upwork | `upwork` | bid · inbound (invites) · listing (Project Catalog) | https://www.upwork.com/nx/search/jobs/ | https://support.upwork.com/ | High |
| 2 | Freelancer | `freelancer` | bid (+ contests) | https://www.freelancer.com/jobs/ | https://www.freelancer.com/support | High |
| 3 | Fiverr | `fiverr` | listing (gigs) · inbound (Briefs, messages) | https://www.fiverr.com/ (seller dashboard) | https://help.fiverr.com/ | Medium-high — productized scopes |
| 4 | Malt | `malt` | inbound (quote requests) | https://www.malt.com/ (freelancer dashboard) | https://help.malt.com/ | High in FR/ES/DE/BE/NL — EU-only |
| 5 | PeoplePerHour | `peopleperhour` | bid (Projects) · listing (Hourlies) | https://www.peopleperhour.com/freelance-jobs | https://support.peopleperhour.com/ | Medium-high — UK/EU |
| 6 | Workana | `workana` | bid | https://www.workana.com/jobs | https://help.workana.com/ | Medium — LATAM, ES/PT |
| 7 | Guru | `guru` | bid · inbound (invites) | https://www.guru.com/d/jobs/ | https://www.guru.com/help/ | Medium |
| 8 | Contra | `contra` | inbound · bid (apply to opportunities) · listing (services) | https://contra.com/opportunities | https://help.contra.com/ | Medium — relationship-first |
| 9 | Truelancer | `truelancer` | bid | https://www.truelancer.com/freelance-jobs | https://support.truelancer.com/ | Medium-low — budget pressure |
| 10 | Twine | `twine` | bid (apply to briefs) | https://www.twine.net/jobs | https://help.twine.net/ | Medium — creative-leaning |

API status per platform lives in each dossier (all `estimated`).

**Operator decision 2026-12-20:** Fiverr and Malt added to the registry. This reverses the earlier exclusion of Fiverr: it joins as a `listing`/`inbound` platform, not as a bidding board.

**Still excluded** (operator decision; do not add without a new one): Toptal, Turing, Andela, Remote OK, Wellfound — talent matching or recruitment, not project work the operator can win through a profile and an offer.

**`generic` slug:** anything not on this list (direct email, referrals, LinkedIn DMs, unlisted boards). Intake normalizes the platform token to a slug; unknown → `generic`.

## Cross-platform invariants

1. **Problem-in-their-words opener.** Never a self-introduction.
2. **Claims ↔ evidence.** Every capability statement maps to profile evidence regardless of length limits — this applies to public profile copy and listings too, not only offers.
3. **Scope shield in every format.** For a DM, one line: "out of scope for this engagement: …". For a listing, the package's "not included" line.
4. **Pricing from posture.** Price from the profile's pricing-posture band and the platform's presentation format — never from the client's budget ceiling. Platform fees are paid out of the price: the **net** after the platform's fee must still clear the walk-away floor.
5. **Operator publishes and submits.** No skill posts a profile, a listing, a proposal, or a message.
6. **Stay on platform.** Moving payment or contact off-platform before a contract breaks most platforms' terms and removes payment protection — treat a client's push to do so as a red flag.

## Cold start (new account, no reviews)

Every platform ranks freelancers with reviews above those without. The first 1–3 contracts matter more than their price. Binding for Bidder OS:

- **Scope smaller, not cheaper.** Win the first reviews with small, well-bounded scopes priced from the band — never below the floor. A tiny scope at a fair price beats a big scope at a discount.
- **Lead with evidence the platform can't show yet:** portfolio items, repos, case studies from the certified profile.
- **Respond fast.** Response time is a ranking input on most platforms (`estimated`).
- **Concentrate.** Two well-run platforms beat ten half-built ones. `@bidder-presence plan` picks where to start.

## Direct email / referral

- Memo style ≤250 words; subject mirrors the ask; the deliverables table travels as an attachment or inline table, not prose.
- No bidding mechanics: no connects, no bid list, no auction — the thread is the proposal.

## LinkedIn / social DM

- ≤120 words; no formal proposal. One question, one proof point, one CTA. A long DM reads as spam.

## Discovery — how opportunities reach the pipeline

Operator-driven: browse a listings URL, answer an invite/brief/quote request, or paste a DM/email/screenshot, then hand it to `@bidder-intake ingest`. Each dossier's **Search & discovery** section says where to look and which filters keep noise out. No skill fetches listings automatically; API scouting (Upwork GraphQL, Freelancer REST v4) is a future capability and would become a skill mode, not a change to intake.

## Per-platform dossiers

`platforms/<slug>.md` — one per platform, same sections:

1. Model & mechanics (+ motions)
2. Platform profile & listings — what to set up before the first offer, the **Account types** a personal or business profile maps to, and the **Ranking & conversion signals** the platform documents (feeds `@bidder-presence` and the platform profiles in `profiles/platforms/`)
3. Search & discovery
4. Bidding & proposal grammar
5. Pricing presentation
6. Client-quality signals
7. Costs & fees (volatile — `estimated`)
8. API
9. Red flags
10. Bidder OS adaptation rules

`@bidder-presence` loads the dossier to build platform profiles (copy, listings, setup checklist, operating guide); `@bidder-offer` loads it at write time; `@bidder-match` reads it for competition and client-quality signals.

## Next action

None — reference registry. Verify a volatile fact at the platform's docs URL before quoting it to a client.
