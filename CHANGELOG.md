# Changelog

## Unreleased

- **Bidder MCP:** agents in a Bidder project read and save the offers of a companion app through an MCP server (`mcp/bidder_mcp.py`) with 11 tools, for Claude Code and OpenCode. `@bidder-deploy-basic` registers it (`app <path>` connects the app). The opportunity skills load comments, platform fees, AI results, links and private marks through it, and stop when a person must decide. `@bidder-profile status` now lists evidence copies that differ from their source and offers written from an older profile. Contract: `concepts/opportunity-store/README.md`. It replaces the unreleased `bin/bidder-data` text commands. Projects without an app work as before.

- **Opportunity records and several offers per opportunity:** each opportunity has a labelled-text record (`opportunity.md`), and each offer its own folder and record (`offers/<offer-id>/offer.md`) with a status. The records are the source of truth, shared with companion apps; `tracker.md` is a summary rebuilt from them. Commands accept an offer id, and `@bidder-offer write <opp-id> new - <name>` adds a scenario. A sent offer is frozen. Format: `concepts/opportunity-records/README.md`. Older layouts are read as described in its §5. Verifier check 23.

- **Organized text input:** `@bidder-intake` and `@bidder-pipeline` read opportunities written as labelled text, pasted or from a text file, with several per file (`Opportunity:` lines or `---`). The input card gains Opportunity, Link, Client and Stack lines; reading rules in `concepts/opportunity-flow/README.md` §2; unmatched labels are kept under `## Other details`. JSON is no longer listed as an input. Example: `opp-EXAMPLE-organized-text.md`.

- **2026-12-21 platform expertise review:** Fiverr, Freelancer.com, Contra, PeoplePerHour, Guru and Malt were already supported. Their dossiers now document Costa Rica registration/payout evidence, payment protection, work-source quality and account verification. Corrected Fiverr hourly eligibility, Freelancer award fees, Contra payout costs and competition handling, PeoplePerHour annual subscription/credits/API documentation, Guru Quote vs WorkRoom/SafePay, and Malt international registration. Presence planning and setup use the new evidence; capture cards and worked examples reflect the mechanics. Removed the bidder-session alias that collided with Agent OS session-control.

- **Guided job → offer flow (new skill `bidder-pipeline`):** the operator pastes a job in any format and `@bidder-pipeline run` takes it through capture → fit → decision → offer → review, ending in a field-by-field **submit sheet** (`opportunities/<opp-id>/submit.md`). It stops only at the four operator-owned points: missing job-page signals, bid/pass, review fixes, and submission. `--follow` goes straight on only for a ≥70 `bid` with no veto. `continue` resumes any opportunity at its next step; `triage` turns a page of posts into briefs plus a ranked quick-screen queue (`reports/YYYYMMDD-triage.md`); `today` is a read-only ranked queue across everything (replies → calls → invites → drafts → follow-ups due → sourcing); `sent` records the operator's submission and the follow-up window. It invokes intake/match/offer unchanged and never bypasses their gates or audits. Spec: `.work/features/operator-opportunity-flow/20261220-SPEC.md`.
- **Concept `opportunity-flow/`:** the flow and its stop points, the operator input card (for calls, referrals, DMs), **capture cards** for all 10 platforms (the job-page signals behind the competition and client-quality factors, 25% of the fit score), the triage quick screen, the queue order, and speed targets (`assumption` until measured).
- **`bidder-intake`:** several posts in one paste (`---`) or the input card; `## Capture signals` in the brief (`unknown` / `operator-reported`); `captured <date>` in tracker Notes. **`bidder-review weekly`:** time-to-submit per platform from the Notes dates. **`bidder-director`:** routes "here's a job", "several jobs", "what do I do today", "I sent it". **START_HERE:** first-run steps 6–9 run through the pipeline; new §1c Daily routine.
- **Registrations (owner-approved):** `SKILL_DEPENDENCIES.md` (ungated orchestrator; `sent` as an operator-statement path to `submitted`), `.cursorrules` + managed-block template skill row, `framework-verify.sh` checks the 11th skill and the 5th concept, platform-profile standard: operating-guide step 4 defaults to `@bidder-pipeline run`.
- **Measured (Claude Code, blind headless runs):** round 1 found 3 defects, fixed as F5–F7: STOP 3 review fixes saved to `review-fixes.md`, so a later session's `approve` refers to a file; follow-up eligibility from the dossier **or** playbook T13; vetoed triage rows labelled `skip — <veto>`. Round 2: the 3 pipeline fixtures pass, plus targeted runs of the review-fix path and `sent` (`.work/reports/20261220-scenarios-pipeline-claude-code.md`).
- **Examples and fixtures:** `opp-EXAMPLE-triage.md`, `opp-EXAMPLE-today.md`, `opp-EXAMPLE-submit.md`; scenario fixtures `pipeline-run-upwork`, `pipeline-triage`, `pipeline-today` (10 in total).

- **Every platform has a worked example:** one-page `examples/platforms/kit-EXAMPLE-<platform>.md` for Freelancer.com, PeoplePerHour, Malt, Workana, Guru, Contra, Truelancer and Twine (account type, key fields, fee arithmetic, listing where sold, first bid/reply in the platform's shape, first setup steps, traps). `@bidder-presence` and `@bidder-offer` point to them as shape references.
- **Dossiers:** every dossier gains `## Official resources` (official help-centre and pricing pages; facts read from search summaries tagged `checked 2026-12-20 (search)`). New facts: Fiverr levels and Success score rules; Freelancer.com Verified badge and Preferred Freelancer criteria (`estimated`); PeoplePerHour 15 monthly proposal credits (`estimated`); Workana 6 free connects a week; Twine Pro allowance and price; Malt visibility rules (≥200-character description, €100 minimum day rate, 3-month inactivity drop-out).
- **Claude Code:** `CLAUDE.md` and `.claude/skills/<id>/SKILL.md` links load the ten skills natively.
- **Fixes from the first scenario run (M4-T4):** `@bidder-presence setup` must change the checkbox and re-read the line before reporting, and shows only the next item (F1); offer standard: a published listing price is `within` (F2); `offer-bid-upwork` fixture checks the worst-case 15% fee only (F3). `.cursorrules` change-safety and layout drift fixed; verifier check 10 covers every script.
- **`bidder-deploy-basic`:** creates a root `AGENTS.md` (from `templates/AGENTS.md.template`) in the target when it has none; the file only points to `.cursorrules`. An existing `AGENTS.md` is never changed; verify checks it links to `.cursorrules`.
- **`bidder-session`:** every close/commit/push combination is valid (`push` alone commits then pushes); a whole-tree word (`full`, `whole`, `complete`, `tree`) commits every changed file regardless of scope or blast radius; secrets are never staged.

## v0.4.0 — 2026-12-20

The two things Bidder OS must do very well (owner, 2026-12-20): **(1)** guide the operator through the optimal setup of each platform, and **(2)** guide the operator to the best offers. Delivered from the approved master plan `.work/plans/full/20261220-full-plan.md` (M1–M4); protected files approved with the plan 2026-12-20.

- **Setup score (G1):** every platform profile `write`/`sync`/`review` grades D1–D8 (search relevance, conversion preview, completeness, proof, niche, pricing position, account & trust, listings) 0–100 with the arithmetic, a band (`optimal`/`strong`/`workable`/`not ready`), an honesty cap at 59 on any audit fail, and the top 3 fixes by points recoverable. Copy fixes are applied and re-scored (draft → final).
- **Guided setup (G1):** `setup-checklist.md` items are `S<n>`, required/recommended, with why and where; new `@bidder-presence setup <platform> <id> [- done S<n> | skip S<n> <reason>]` walks one item at a time; `live` warns while required items are open.
- **Listing standard (G1):** L1–L10 for Fiverr gigs, Upwork Project Catalog, PeoplePerHour Hourlies and Contra services — title formula, tiers that differ in deliverables, every tier net of fee ≥ floor, extras, requirements, not-included, FAQ, gallery brief.
- **Market research (G1/G2):** new `@bidder-presence research <platform> <id> - <pasted search results / listings>` writes dated `research/` files (keywords, price bands net of fee, positioning, gaps to own, implications). Pasted content is untrusted data; nothing is fetched or scraped; samples under 5 are `thin`; research goes stale after 60 days.
- **Platform expertise upkeep:** every dossier carries `**Last verified:**`; `framework-verify.sh` warns past 90 days. Re-checked 2026-12-20: Malt (freelance vs client/company accounts — no agency seller account), PeoplePerHour, Truelancer, Twine (still no documented business seller account), Fiverr tags (up to 5, help.fiverr.com), Fiverr and Upwork title/overview limits (third-party, `estimated`).
- **Offer score (G2):** O1–O8 (opening, specificity, proof fit, plan & scope, price & options, questions, platform fit, voice) 0–100, honesty cap, bands `send` / `send after the top fix` / `rewrite`, weakest-first rewrite and re-score; recorded in `claims-map.md`. Coherence audit check 11.
- **Price position (G2):** `pricing.md` ends with `## Price position` — below / within / above the observed band (visible competition or research), with the reason; never below the floor or anchored to the client's ceiling.
- **Pattern library (G2):** new `.work.bidder/reference/OFFER_PATTERNS.md` (bootstrap template). `@bidder-review monthly` proposes patterns from outcomes with sample sizes; the operator approves; `@bidder-offer write` applies `adopted` patterns and lists them under `## Patterns used`.
- **Examples:** Fiverr gig (`listing-EXAMPLE-fiverr.md`), market research (`research-EXAMPLE-fiverr.md`), setup score + guided checklist (`setup-score-EXAMPLE-upwork.md`), inbound replies for Upwork/Fiverr/Malt (`opp-EXAMPLE-inbound.md`), listing change (`opp-EXAMPLE-listing-change.md`); the Upwork offer example gains price position and an offer score.
- **Evaluation:** `examples/scenarios/` — 7 fixtures (4 setup, 3 offer) with expected properties and must-nots.
- **`framework-verify.sh`:** checks 19–22 (dossier freshness, G1 contract, G2 contract, scenario fixtures), new presence modes, new examples and template; self-test plants 13 defects.
- **CI:** `.github/workflows/verify.yml` — shell syntax, `framework-verify.sh`, `--self-test` and an idempotent bootstrap smoke test on every push to `main` and every pull request (owner decision U2).
- **Docs:** director routes (score, setup, research, "what works for me"), README, START_HERE, CONVENTIONS, `.cursorrules`, managed block, skills README, SKILL_DEPENDENCIES; `templates/profiles/**` added to the protected files.

## v0.3.0 — 2026-12-20

Profiles become a first-class tree in the operator's project: core profiles (personal and/or business) and, per platform, platform profiles built from them. Operator decision 2026-12-20; protected files approved 2026-12-20.

- **Layout:** `profiles/` at the thin client's project root — `profiles/<id>/PROFILE.md` + `evidence/` (core) and `profiles/platforms/<platform>/<id>/` (platform). `.work.bidder/` keeps pipeline memory only. `bootstrap.sh` scaffolds `profiles/README.md` and `profiles/platforms/README.md` (templates moved to `templates/profiles/`); it refuses to scaffold beside a legacy `.work.bidder/profiles/` layout and points to `@bidder-profile migrate`.
- **Core profiles:** `Kind: personal | business` header (audit check 7), `Pair:` cross-reference, publishable vs held-back items in § Platform assets. `@bidder-profile create <personal|business>`; `list` shows core and platform profiles with sync state; new `migrate` mode.
- **Platform profiles:** new standard `standards/20261220-PLATFORM-PROFILE-STANDARD.md` — one platform × one certified core profile; files `PLATFORM_PROFILE.md`, `profile-copy.md`, `listings.md`, `setup-checklist.md`, `operating-guide.md` (seven sections: go-live → finding work → weekly rhythm → per opportunity → after sending → after the win → measure), `claims-map.md`; index with `State` (`drafted`/`live`) and `Sync` (`current`/`stale`); 10-check audit.
- **`@bidder-presence`:** `write <platform> <personal|business|id>`, new `sync` mode, kind-fit line in `plan`, optimization against the dossier's ranking signals; writes `profiles/platforms/`.
- **Platform expertise:** every dossier gains **Account types** (how a personal vs a business profile maps to the platform's account types) and **Ranking & conversion signals**, researched 2026-12-20 from each platform's own help pages where they exist; third-party claims tagged `estimated`, undocumented points `unknown — verify`.
- **Other skills and docs:** session, match, offer, review, bootstrap, deploy-basic and director read the new paths; session commits `.work.bidder` and `profiles` in a consumer project; offer stays consistent with the platform profile the client will open. README, START_HERE, CONVENTIONS, `.cursorrules` and the managed block updated.
- **`framework-verify.sh`:** checks the new standard, the `templates/profiles/` sources, the platform-profile file contract and `bidder-presence` modes, `Kind`, dossier account/ranking lines, and that no live doc points at the legacy layout; `--self-test` plants three more defects (7 total).
- **Examples:** example profile carries `Kind: personal`; new `examples/platforms/operating-guide-EXAMPLE-upwork.md`.

## Unreleased (folded into v0.3.0) — 2026-12-20

Profile-standard and `@bidder-profile` clarifications from first real deployment (thin client `pilo.ai.bidder.project`: two paired profiles built from a live operator corpus).

- **Unknown constraints:** binding handling — a corpus-absent rate floor or concurrency cap stays `unknown` with a resolution path; audit check 5 fails (profile stays `Draft`, gap routed to `UNKNOWNS.md` + `Needs:` header). Numbers are never invented to pass an audit.
- **Paired individual/business profiles:** guidance in `@bidder-profile` I0 and the profile standard — individual carries skill-level capabilities/proof; business carries delivery shapes/compliance; cross-reference by path; no duplication.
- **Marketplace display rates:** pricing-posture rules — a marketplace display rate is a listing signal/floor for the advertised scope, not necessarily a billing rate; record the lane's treatment; derivable walk-away floors may be recorded with the derivation cited.

Consistency fixes from a framework review:

- **`@bidder-profile audit`:** a certified profile's header is set to `Certified (<date>)`, the token the profile standard and the profile index use (was `PASS`, which no reader recognized as a profile state).
- **`@bidder-deploy-basic`:** `- /path/to/target update` and `- /path/to/target status` from the source are now defined; `update` on an empty target falls back to `deploy` and says so.
- **`@bidder-offer revise`:** no longer moves a `submitted` row back to `drafted`.
- **`@bidder-intake status`** counts the real stages (`won`/`lost`/`passed`, not `closed`); **`@bidder-review`** pre-check lists `qualified` as beyond `captured`.
- **`@bidder-bootstrap`:** skeleton list now matches `bootstrap.sh` (`README.md`, `research/research_index.md`, `reports/README.md`), as the templates sync rule requires.
- **Docs:** README path convention rewritten (memory never lives in the framework repo); quickstart runs bootstrap before session start; review gate wording matches the skill; START_HERE's bootstrap command sets `REPO_ROOT`; `skills/README.md` lists director's `list` mode; `.cursorrules` layout lists `winning-playbook`.
- **Examples:** offer cover letter is 192 words (`wc -w`), not 198; profile years of experience tagged `estimated` (the proof points can't measure 12 years).
- **`.gitignore`:** added; ignores secrets/temp folders, env files, keys, and `.work.bidder/` in this framework repo.
- **Protected files (approved 2026-12-20):** offer standard § Platform adaptation — the sales-motion paragraph moved above the platform table (it split the table, leaving the rows without a header); `skills/SKILL_DEPENDENCIES.md` — `bidder-offer` row now says review/revise need an existing `offer/` package, matching the skill.

## v0.2.0 — 2026-12-20

End-to-end guidance from profile to offer on 10 platforms.

- **Platforms:** Fiverr and Malt added (operator decision 2026-12-20; reverses the Fiverr exclusion). Registry now 10 platforms.
- **Sales motions:** registry classifies each platform as `bid`, `inbound`, and/or `listing`; intake records the motion, match reads competition per motion, offer picks the package shape per motion (proposal, custom offer, Malt quote, package change).
- **New skill `@bidder-presence`:** plan (which platforms per profile), write (platform profile copy, listings, setup checklist, claims map), review, live, status; presence ledger `.work.bidder/platforms/README.md`. Match/offer warn when the platform has no live presence.
- **Dossiers:** every dossier gains § Platform profile & listings and § Search & discovery; new `fiverr.md` and `malt.md`. Upwork fee corrected to the variable 0–15% per-contract fee (checked 2026-12-20).
- **Pricing:** the floor test uses the price net of the platform fee (skills; standard change pending approval).
- **Fixes:** `@bidder-review status` now reconciles as the standards require (was read-only — contradiction); `@bidder-session start` in the source repo runs the framework check instead of redirecting to bootstrap.
- **START_HERE:** First-run journey (steps 0–10) and presence section.
- **Protected files (approved 2026-12-20):** offer standard (Fiverr/Malt rows, motions, net-of-fee floor, specificity, tactics, follow-up limit), conventions, skill dependencies, cursorrules template, tracker template (`Motion`, `Response` columns), PLATFORM_NOTES template, new presence-ledger template, bootstrap (`platforms/`; `BOOTSTRAP_SKIP_CURSORRULES` with the old misspelling still honored).
- **Winning playbook** (`concepts/winning-playbook/`): funnel metrics and tactics T1–T25; offers record `## Tactics used`; `@bidder-review` reports funnel rates and a tactic audit with sample sizes.
- **`@bidder-offer`:** new `followup` (one follow-up, platform-rule aware) and `interview` (call prep + post-call scope confirmation) modes; 2–3 scope options and a small paid first milestone; specificity check.
- **Fees:** freelancer-side fees of all 10 platforms checked by web search 2026-12-20 (Freelancer, PeoplePerHour, Guru, Workana, Truelancer, Contra, Twine updated; Twine "Plus" → "Pro").
- **`framework-verify.sh`:** checks dossier sections, the canonical slug list, offer playbook hooks, the new concept and examples; `--self-test` now plants four defects in a temp copy and fails unless each is caught (previously printed PASS without testing).
- **Examples:** full offer package (`opp-EXAMPLE-offer.md`); fit example no longer claims an unevidenced alerting capability.

## v0.1.0 — 2026-12-20

Initial skeleton of Bidder OS, modeled on the Business OS framework conventions.

- **Skills (9):** `bidder-session`, `bidder-bootstrap`, `bidder-deploy-basic`, `bidder-profile`, `bidder-intake`, `bidder-match`, `bidder-offer`, `bidder-review`, `bidder-director`.
- **Standards (3):** bidder conventions, profile standard, offer standard (incl. creative-bridging rules and platform adaptation matrix).
- **Concepts (3):** profile model, platform adaptation, opportunity fit.
- **Templates:** `templates/bootstrap.sh`, `.work.bidder/` skeleton templates, `.cursorrules` managed-block snippet.
- **Scripts:** `scripts/framework-verify.sh` (structural baseline check).
- **Contracts:** operator handoff contract + document clarity contract in `skills/SKILL_DEPENDENCIES.md`.
- **Gates:** global `profiles-ready` (promoted only by `@bidder-profile audit`); per-opportunity stage machine `captured → qualified → drafted → submitted → won/lost/passed`.
- **Platform expertise:** canonical registry of 8 bidding marketplaces (`concepts/platform-adaptation/README.md`) + per-platform dossiers (`platforms/<slug>.md`): mechanics, proposal grammar, costs, red flags, adaptation rules.
- **Agent rules:** root `.cursorrules` (self-hosted — Agent OS axioms block verbatim + Bidder OS rules) and a thin `AGENTS.md` pointer to it.
- **Examples:** `examples/` reference examples (profile, brief, fit) — shape references, not memory.
