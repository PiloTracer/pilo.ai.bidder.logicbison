# Setup score and guided setup: upwork / senior-backend
Status: In review (2026-12-20)
Needs: operator works the required setup items

> Reference example — fabricated but plausible; scores `examples/platforms/presence-EXAMPLE-upwork.md` (the draft copy) per `standards/20261220-PLATFORM-PROFILE-STANDARD.md` § Setup score and shows `setup-checklist.md` per § Guided setup. In a real project the score lives in `profiles/platforms/upwork/senior-backend/PLATFORM_PROFILE.md` § Setup score and the checklist in `setup-checklist.md`. Do not copy into a project.

## Setup score

Upwork motions: bid · inbound · listing (Project Catalog) → D8 applies. Audit: 10/10 PASS, so no honesty cap.

| # | Dimension | Weight | Draft | Final | Reason (dossier line or rule) |
|---|-----------|--------|-------|-------|-------------------------------|
| D1 | Search relevance | 20 | 4 | 4 | "ERP", "order sync", "API" in title, preview and skills (dossier **Ranking & conversion signals**: title, overview, skills). No `research/` yet — can't confirm which terms clients search |
| D2 | Conversion preview | 15 | 5 | 5 | first ~2 lines = client outcome + what's delivered (dossier: the search-card preview) |
| D3 | Field completeness | 10 | 3 | 4 | draft title 79 characters vs `estimated` ≤70 → shortened to 67; languages and employment history still to fill on the platform (S6) |
| D4 | Proof & portfolio | 15 | 5 | 5 | one portfolio item per publishable proof point, all evidenced |
| D5 | Niche focus | 10 | 5 | 5 | one niche (ERP/order sync) on the specialized profile (T23) |
| D6 | Pricing position | 10 | 3 | 4 | $95/h fails the floor at a 15% fee ($80.75) → raised to $100/h ($85.00 net at 15%); no market band yet |
| D7 | Account & trust setup | 10 | 3 | 3 | identity verification and photo open (S2, S3) — operator work |
| D8 | Listings | 10 | 0 | 5 | Project Catalog is a motion here and the draft had no project → added "Store ↔ ERP order sync with zero data loss: audit + build" (57 characters; L1–L10 pass) |

Draft = 20×4/5 + 15 + 10×3/5 + 15 + 10 + 10×3/5 + 10×3/5 + 0 = 16 + 15 + 6 + 15 + 10 + 6 + 6 + 0 = **74 — `workable`**
Final = 16 + 15 + 8 + 15 + 10 + 8 + 6 + 10 = **88 — `strong`**

**Top 3 fixes (draft, by points recoverable):**
1. D8 (+10) — add a Project Catalog project for the order-sync cluster (dossier § Platform profile & listings, Project Catalog line). *Applied.*
2. D6 (+4) — raise the rate to ≥ $100/h so the net clears $85 at Upwork's worst-case 15% fee (derivation rule 4). *Applied.*
3. D3 (+4) — shorten the title to ≤70 characters (dossier `estimated` limit; confirm in the editor). *Applied.*

**Remaining to reach `optimal`:** D7 (+4) S2–S3 operator verification; D1 (+4) `@bidder-presence research upwork senior-backend - <pasted search results>`; D3 (+2) S6.

## setup-checklist.md

Progress: required 2/6 · recommended 1/4

- [x] S1 (required) Keep the individual freelancer account; add a specialized profile for ERP/order sync — why: Account types (`personal` → freelancer profile) — where: Profile → Specialized profiles — done 2026-12-20
- [ ] S2 (required) Complete identity verification — why: D7; unverified accounts can be limited in bidding or payouts (`estimated` — confirm at support.upwork.com) — where: Settings → Identity verification
- [ ] S3 (required) Upload a clear head-and-shoulders photo — why: D7, search card — where: Profile → photo
- [x] S4 (required) Paste title (67 ch), overview and rate $100/h from `profile-copy.md` — why: D1–D3, D6 — where: Profile → edit — done 2026-12-20
- [ ] S5 (required) Publish the Project Catalog project from `listings.md` — why: D8 — where: Project Catalog → Create a project
- [ ] S6 (required) Add languages (English native, Spanish native) and employment history — why: D3, field completeness — where: Profile → Languages / Employment
- [x] S7 (recommended) Set availability to "More than 30 hrs/week" — why: dossier § Search & discovery (invites) — done 2026-12-20
- [ ] S8 (recommended) Save two searches with alerts: "ERP integration" and "order sync", budget filter ≥ $4,000 fixed / ≥ $100/h — why: operating guide §2
- [ ] S9 (recommended) Plan the first 1–3 small scopes (cold start, registry § Cold start) — why: Job Success Score needs 2+ contracts with 2+ clients
- [~] S10 (recommended) Freelancer Plus subscription — skipped 2026-12-20: not until the first contract

**Next open item (what `@bidder-presence setup upwork senior-backend` shows):**

> **S2 — Complete identity verification** (required).
> Where: Upwork → Settings → Identity verification (help: https://support.upwork.com/).
> Why: D7 — unverified accounts can be limited in bidding or payouts (`estimated`; confirm at support.upwork.com).
> When done, run `@bidder-presence setup upwork senior-backend - done S2`.

## Next action

`@bidder-presence setup upwork senior-backend - done S2` once identity verification is complete.
