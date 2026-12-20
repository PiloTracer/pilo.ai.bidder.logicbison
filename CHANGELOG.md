# Changelog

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
