# Changelog

## Unreleased — 2026-12-20

Profile-standard and `@bidder-profile` clarifications from first real deployment (thin client `pilo.ai.bidder.project`: two paired profiles built from a live operator corpus).

- **Unknown constraints:** binding handling — a corpus-absent rate floor or concurrency cap stays `unknown` with a resolution path; audit check 5 fails (profile stays `Draft`, gap routed to `UNKNOWNS.md` + `Needs:` header). Numbers are never invented to pass an audit.
- **Paired individual/business profiles:** guidance in `@bidder-profile` I0 and the profile standard — individual carries skill-level capabilities/proof; business carries delivery shapes/compliance; cross-reference by path; no duplication.
- **Marketplace display rates:** pricing-posture rules — a marketplace display rate is a listing signal/floor for the advertised scope, not necessarily a billing rate; record the lane's treatment; derivable walk-away floors may be recorded with the derivation cited.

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
