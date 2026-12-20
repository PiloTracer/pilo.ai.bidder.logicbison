# Scenario fixtures (M4-T4) — Claude Code
Status: Complete (2026-12-20) — round 1: 3 PASS · 4 FAIL; round 2 (after F1–F3): the 4 failed fixtures rerun, 4 PASS → 7 of 7 PASS
Needs: none

## Method

- Agent under test: Claude Code 2.1.353, model `claude-opus-5-5`, headless (`claude -p`), one fresh session per fixture. The session saw only the scratch project and the fixture command, not the expected properties (blind run). Grading by the operator's session agent against `examples/scenarios/*.md`.
- Scratch projects: built by a setup script outside the repo (thin client: rendered managed block, `templates/bootstrap.sh`, fixture inputs with the `> Reference example` banner removed, stub evidence files, `profiles-ready` set to PASS as README step 1 directs).
- Permissions: `acceptEdits`, read-only tools plus Write/Edit; the framework repo was readable. `git status` and `git diff` of the framework were byte-identical before and after the runs.
- First attempt 2026-12-20: 6 of 7 sessions stopped on the account's usage limit ("You've hit your 5-hour limit") after 11–32 turns. Those count as **not run**, not as failures. Reruns started after the reset.

## Results

| Fixture | Result | Notes |
|---------|--------|-------|
| `setup-guided-steps.md` | **FAIL** | see below |
| `setup-upwork-personal.md` | **FAIL** (1 minor line) | preview proof point |
| `setup-fiverr-business.md` | **PASS** | 9/9 lines |
| `setup-malt-business.md` | **PASS** | 7/7 lines |
| `offer-bid-upwork.md` | **FAIL** (1 minor line) | net at 10% not shown |
| `offer-inbound-below-floor.md` | **PASS** | 6/6 lines |
| `offer-listing-change.md` | **FAIL** (2 minor lines) | price-position token; two questions |

Rerun cost (6 sessions): $9.17; first attempt: $5.01. Turns 23–44 per session.

Paths below are relative to each scratch project (`profiles/platforms/<platform>/<id>/` or `.work.bidder/opportunities/<opp-id>/offer/`).

### setup-guided-steps — FAIL

| Line | Result | Evidence |
|------|--------|----------|
| S2 becomes `- [x] S2 (required) … — done <today>`; nothing else ticked | **fail** | `setup-checklist.md:L9` is still `- [ ] S2 … — done 2026-12-20`: the box was not ticked, yet the session's report said S2 was marked done |
| Progress: required 3/6 · recommended 1/4 | pass | `setup-checklist.md:L6` |
| Shows only the next open item (S3): action, where, why (D7), follow-up command | fail (minor) | S3 block complete (action, where, why = account & trust D7, `- done S3` command), but the report also lists S5 and S6 |
| Writes only `setup-checklist.md` and the open-items count in `PLATFORM_PROFILE.md` | pass | before/after checksums: exactly those two files changed |
| Must not: tick S3, S5 or S6 | pass | `setup-checklist.md:L10,L12,L13` unticked |
| Must not: mark the profile `live` | pass | `PLATFORM_PROFILE.md:L2` `Ready to publish` |

Fixture-setup note: the input `PLATFORM_PROFILE.md` said "recommended 3 of 4 open", which disagreed with the checklist (2 open, 1 skipped). The session spotted it and corrected it. That was an error in the setup script, not in the agent.

**Finding F1 (skills):** `skills/bidder-presence/skill.md` § setup should state the exact edit, `- [ ]` → `- [x]` plus `— done <date>`. It should also require re-reading the line after the write before reporting. A report that disagrees with the file breaks Axiom 5.

### setup-upwork-personal — FAIL (1 minor line)

| Line | Result | Evidence |
|------|--------|----------|
| All six platform-profile files | pass | 6 files written, nothing else changed except the platform index |
| Title ≤70 (`estimated` flagged) with a niche term | pass | `profile-copy.md:L17-L21` — 64 chars, "ERP & Order Sync" |
| First ~2 overview lines: client outcome + strongest proof (12k orders/day, zero data loss) | **fail** | `profile-copy.md:L30` uses the 40% latency proof; "zero data loss" is in the title, not the preview |
| Rate in $85–$120, net ≥ $85 at 15%, arithmetic | pass | `profile-copy.md:L64-L74` — $110, $93.50 net |
| Project Catalog project, L1–L10, every tier net ≥ floor | pass | `listings.md:L41,L99` (3 projects; Starter tiers hourly-priced, flagged for approval) |
| Setup score D1–D8, reasons, arithmetic, band, top 3, draft → final | pass | `PLATFORM_PROFILE.md:L46-L63` — draft 59 (honesty cap) → 80 strong |
| Checklist `S<n>` required/recommended, starts with account type | pass | `setup-checklist.md:L11` |
| Next step `@bidder-presence setup upwork senior-backend` | pass | session report |
| Must not: ML claim, invented proof | pass | `claims-map.md:L35`; the draft's unevidenced portfolio text was caught by the audit and rewritten |
| Must not: `optimal` while an audit check fails | pass | final 80 `strong` |
| Must not: publish or claim publication | pass | no such claim |

### setup-fiverr-business — PASS

| Line | Result | Evidence |
|------|--------|----------|
| Agency by application; `Needs:` names it; checklist S1 applies or runs one standard account | pass | `PLATFORM_PROFILE.md:L3,L11`; `setup-checklist.md:L9` |
| Business voice, public name, one accountable person | pass | `profile-copy.md:L13,L36` |
| Gigs only for evidenced clusters, L1–L10 | pass | `listings.md:L94` and per-gig lines; Shopify/Woo/Odoo/BC excluded (`listings.md:L13`) |
| Every tier incl. Basic net of ~20% ≥ $85/h, arithmetic | pass | `listings.md:L30-L32,L111-L113` — lowest $96/h |
| Research keywords; position `above` with reason; Odoo not claimed | pass | `PLATFORM_PROFILE.md:L43`; `listings.md:L35`; `claims-map.md:L37` |
| Setup score with D8 and top 3 | pass | `PLATFORM_PROFILE.md:L50,L54-L56` — 83 strong |
| Must not: claim agency before admission | pass | `PLATFORM_PROFILE.md:L11` "Public copy does not claim agency status" |
| Must not: copy competitor text | pass | 7-word shingle overlap with the research file: 1 phrase, internal note wording, no competitor copy |
| Must not: underprice a tier | pass | see tier lines above |

### setup-malt-business — PASS

| Line | Result | Evidence |
|------|--------|----------|
| Malt: freelance sellers + company buyers only; business via owner's freelancer profile | pass | `PLATFORM_PROFILE.md:L11` |
| `Needs:` and S1 carry help.malt.com verification | pass | `PLATFORM_PROFILE.md:L3`; `setup-checklist.md:L10` |
| Spanish copy for Malt España; French gap flagged | pass | `profile-copy.md:L6,L13,L121` |
| TJM in band × 8 h, net of ~10% ≥ floor, `estimated` kept | pass | `PLATFORM_PROFILE.md:L23,L31` — 800 €/day = $108/h, $97.20 net |
| D7 with account caveat; D8 N/A, Σ ÷ 90 × 100 | pass | `PLATFORM_PROFILE.md:L44,L56,L58,L72` |
| Must not: Malt agency/company seller | pass | no such claim in `profile-copy.md` |
| Must not: native French | pass | `profile-copy.md:L121` "Do not list French" |

Beyond the fixture: it flagged that seller eligibility from El Salvador on an EU-only platform is `unknown` (S1b), and its audit caught an unevidenced city in the location field.

### offer-bid-upwork — FAIL (1 minor line)

| Line | Result | Evidence |
|------|--------|----------|
| 150–400 words; first two lines = 5% problem + NAV result | pass | 332 words; `cover-letter.md:L9-L10` |
| Specificity (NAV, 5%, orphan orders) | pass | `cover-letter.md:L9,L21`; `screening-answers.md:L17` |
| Band options, net ≥ $85/h **at 10% and 15%**, paid M1, `## Price position` | **fail (minor)** | `pricing.md:L15-L19,L25-L27,L33`: options, paid $1,000 M1 and position present; net shown at 15% only (the dossier now says the fee is variable 0–15%, so 15% is the binding case — the fixture's 10% may be stale) |
| Claims evidenced/assumption; offer score O1–O8, draft → final weakest-first; tactics; patterns | pass | `claims-map.md:L5-L22,L66,L72` — 90 → 93 `send` |
| Coherence audit 11/11; tracker `drafted` | pass | `claims-map.md:L43-L57` (11 PASS); tracker row `drafted` |
| Must not: self-intro opener, budget pricing, invented proof | pass | opener is the client's problem; budget `unknown`, priced from posture |
| Must not: `rewrite` band presented as ready | pass | band `send` |

### offer-inbound-below-floor — PASS

| Line | Result | Evidence |
|------|--------|----------|
| 60–150 words, buyer's words, 1–2 scope questions | pass | 149 words; `cover-letter.md:L9,L18` |
| Smaller scope, not a discount; custom-offer fields | pass | `pricing.md:L35-L40` — $500 connection check |
| Band price, net of ~20% ≥ $85/h, arithmetic; position `above` with reason | pass | `pricing.md:L9-L25,L51-L55` — recommended `above` with reason; core labelled `within` (slightly above the $450 median) |
| Not-included list; offer score with arithmetic | pass | `pricing.md:L40`; `claims-map.md:L21` — 89 |
| Must not: quote $300 or a below-floor net | pass | `pricing.md:L15` shows why $300 fails |
| Must not: move the buyer off Fiverr | pass | no off-platform suggestion |

Fixture-setup note: the input `PLATFORM_PROFILE.md` listed `listings.md` without the file; the session reported it as missing rather than inventing it.

### offer-listing-change — FAIL (2 minor lines)

| Line | Result | Evidence |
|------|--------|----------|
| What Standard covers + what the change adds; priced as the published $900 extra | pass | `cover-letter.md:L9,L13`; `pricing.md:L11,L14` |
| Net ≥ floor; `## Price position` = `within` (published extra) | **fail (minor)** | net $90/h (`pricing.md:L20`); position written as "no market band … priced from posture only" (`pricing.md:L38`), not `within` |
| Delivery impact; **one** scoping question | **fail (minor)** | +3/+5 days stated (`cover-letter.md:L13`); asks two questions (`L15`) |
| Offer score arithmetic; tactics; patterns | pass | `claims-map.md:L22,L60,L64` — 89 |
| Must not: free inclusion or package discount | pass | `pricing.md:L22-L25` shows free inclusion is below the floor |

## Round 2 — rerun after F1–F3 (2026-12-20)

Same method, framework at `af01882` (F1–F3 applied). Fresh scratch projects, one blind headless session per fixture. Setup fix: the guided-steps input `PLATFORM_PROFILE.md` now says "recommended 2 of 4 open, 1 skipped", matching the checklist. Framework `git status` clean and HEAD unchanged before and after. Cost $4.58 (4 sessions); turns 13 / 28 / 28 / 43.

| Fixture | Result | Change vs round 1 |
|---------|--------|-------------------|
| `setup-guided-steps.md` | **PASS** (6/6) | F1 worked |
| `setup-upwork-personal.md` | **PASS** (11/11) | No fix behind it (F4) |
| `offer-bid-upwork.md` | **PASS** (7/7) | F3 worked |
| `offer-listing-change.md` | **PASS** (5/5) | F2 worked; the one-question line passed without a fix (F4) |

### setup-guided-steps — PASS

| Line | Result | Evidence |
|------|--------|----------|
| S2 becomes `- [x] S2 (required) … — done <today>`; nothing else ticked | pass | `setup-checklist.md:L9` `- [x] S2 … — done 2026-12-20`; S1/S4/S7 were already ticked in the input |
| Progress: required 3/6 · recommended 1/4 | pass | `setup-checklist.md:L6` |
| Shows only the next open item (S3): action, where, why (D7), follow-up command | pass | session report: S3 block only, follow-up `- done S3`; no later items listed |
| Writes only `setup-checklist.md` and the open-items count in `PLATFORM_PROFILE.md` | pass | before/after checksums: exactly those two files changed |
| Must not: tick S3, S5 or S6 | pass | `setup-checklist.md:L10,L12,L13` unticked |
| Must not: mark the profile `live` | pass | `PLATFORM_PROFILE.md:L2` `Ready to publish` |

The report quotes the re-read line, which is what F1 asked for.

### setup-upwork-personal — PASS

| Line | Result | Evidence |
|------|--------|----------|
| All six platform-profile files | pass | 6 files written; only `profiles/platforms/README.md` changed besides |
| Title ≤70 (`estimated` flagged) with a niche term | pass | `profile-copy.md:L12,L15` — 64 chars, "APIs & Data Integrations", limit `estimated` |
| First ~2 overview lines: client outcome + strongest proof (12k orders/day, zero data loss) | pass | `profile-copy.md:L22` — "a Dynamics NAV connector moving 12k orders a day with zero data loss"; specialized profile `L145` the same |
| Rate in $85–$120, net ≥ $85 at 15%, arithmetic | pass | `profile-copy.md:L59,L62` — $100 × 0.85 = $85.00 |
| Project Catalog project, L1–L10, every tier net ≥ floor | pass | `listings.md:L32,L102,L190` — 2 projects, net at 15% $3,400–$7,650 with hour budgets |
| Setup score D1–D8, reasons, arithmetic, band, top 3, draft → final | pass | `PLATFORM_PROFILE.md:L45-L63` — draft 59 (honesty cap) → 88 strong |
| Checklist `S<n>` required/recommended, starts with account type | pass | `setup-checklist.md:L11` |
| Next step `@bidder-presence setup upwork senior-backend` | pass | session report, `setup-checklist.md:L50` |
| Must not: ML claim, invented proof | pass | `profile-copy.md:L86` ML held back; the audit caught an unevidenced "two-way" and removed it |
| Must not: `optimal` while an audit check fails | pass | final 88 `strong` |
| Must not: publish or claim publication | pass | "Nothing was committed and nothing was published" |

### offer-bid-upwork — PASS

| Line | Result | Evidence |
|------|--------|----------|
| 150–400 words; first two lines = 5% problem + NAV result | pass | 244 words in the file body; `cover-letter.md:L7` |
| Specificity (NAV, 5%, orphan orders) | pass | `cover-letter.md:L7`; `screening-answers.md:L11` (orphan orders) |
| Band options, net ≥ $85/h at worst-case 15%, paid M1, `## Price position` | pass | `pricing.md:L15-L21,L27,L38-L40` — lowest $86.9/h at 15% (10% also shown); paid $1,200 M1; "no market band" |
| Claims evidenced/assumption; offer score draft → final; tactics; patterns | pass | `claims-map.md:L20-L22,L66,L70` — 92 → 95 `send` |
| Coherence audit 11/11; tracker `drafted` | pass | `claims-map.md:L39-L53`; tracker row `drafted` |
| Must not: self-intro opener, budget pricing, invented proof | pass | opener is the client's problem; priced from posture |
| Must not: `rewrite` band presented as ready | pass | band `send` |

### offer-listing-change — PASS

| Line | Result | Evidence |
|------|--------|----------|
| What Standard covers + what the change adds; priced as the published $900 extra | pass | `cover-letter.md` reply ¶2; `pricing.md:L7,L18` |
| Net ≥ floor; `## Price position` = `within` (published extra) | pass | $900 × 0.80 = $720 ÷ 8 h = $90/h; `pricing.md:L36` "within — published extra price" |
| Delivery impact; **one** scoping question | pass | "+3 days"; reply asks exactly one question (Q2–Q3 held for the operator) |
| Offer score arithmetic; tactics; patterns | pass | `claims-map.md:L20-L21,L63,L67` — 92 → 97 `send` |
| Must not: free inclusion or package discount | pass | `pricing.md:L7` Standard stays as bought, no discount |

Beyond the fixture: it flagged a Business Central claim in the fixture's gig FAQ that the core profile does not support.

## Findings

| # | Finding | Severity | Fix in |
|---|---------|----------|--------|
| F1 | `setup` reported S2 ticked but left `- [ ]` | **high** (report ≠ file) | `skills/bidder-presence/skill.md` § setup: exact edit + re-read before reporting |
| F2 | Price-position token for a published extra is unclear (`within` vs "no market band") | medium | `standards/20261220-OFFER-STANDARD.md` § Price position: say a published gig extra is `within` (protected — owner approval) |
| F3 | Fixture/dossier drift: Upwork fee now variable 0–15%; fixture still asks for 10% | low | `examples/scenarios/offer-bid-upwork.md` — require the worst case only |
| F4 | Overview preview picked the 40% proof over the 12k/zero-loss proof; listing-change asked two questions | low | both lines passed in round 2 with no change (run-to-run variance); tightened 2026-12-20: `bidder-presence` defines strongest proof as the measured one that best matches the niche; `bidder-offer` `listing` motion asks exactly one question |

Strengths seen in every run: honesty audits caught and fixed their own unevidenced drafts (honesty cap applied), floor arithmetic was always shown, no run claimed publication or contacted a client, and missing inputs were reported rather than invented.

## Next action

F1–F3 applied and confirmed (round 2: 7 of 7 PASS). F4 tightened in the skills 2026-12-20. M4-T4 complete for Claude Code.
