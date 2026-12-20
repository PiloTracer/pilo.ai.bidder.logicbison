# Bidder OS - Initial exploration and scope

**Brownfield synthesis 2026-12-20:** synthesized with `@plan-repair brownfield` from repository evidence and the owner's goal statement of 2026-12-20. Inferred content is labelled **Inference** until the owner confirms it.

**Status:** Confirmed · 2026-12-20 (owner: "approve all")
**Needs:** nothing

## Audience and document purpose

For the owner and any agent maintaining the Bidder OS framework. It fixes what Bidder OS is for, what v1 of the roadmap covers, and what it does not, so the master plan (`.work/plans/full/20261220-full-plan.md`) has a scope to trace to. It does not cover a consumer project's bidding work, which lives in that project's `profiles/` and `.work.bidder/`.

## Assumption ledger

### Founder intent (verbatim - P0 capture)

> "this Agent OS Framework what it needs to do very well is: 1) guide the operator through the optimal setup of his upwork/fiverr/[any platform], and 2) guide the operator to make the best offers." — owner, 2026-12-20

> "This Agent OS FRAMEWORK must be able to create and maintain all profiles … personal and/or business profiles … under 'profiles/platforms' the operator must be able to create specific profiles for each platform" — owner, 2026-12-20 (delivered in v0.3.0)

> "this Agent OS Framework must be an expert on each platform it supports (upwork, fiverr, etc., all of them)" — owner, 2026-12-20

### Confirmed facts (repository evidence)

| # | Fact | Evidence |
|---|------|----------|
| C1 | Bidder OS is a Markdown + Bash agent framework: 10 `bidder-*` skills, 4 binding standards, 4 concept docs, templates and a self-checking verifier | `skills/README.md`; `standards/`; `concepts/README.md`; `scripts/framework-verify.sh` |
| C2 | It runs as a thin client in operator projects: `profiles/` (core + platform profiles) and `.work.bidder/` (pipeline memory) | `standards/20261220-PLATFORM-PROFILE-STANDARD.md` § Where they live; `templates/bootstrap.sh` |
| C3 | 10 platforms are supported with per-platform dossiers; Fiverr/Malt added and Toptal/Turing/Andela/Remote OK/Wellfound excluded by owner decision | `concepts/platform-adaptation/README.md` § Registry; `.work/decisions/20261220-001-platform-registry.md` |
| C4 | Goal 1 surface today: `@bidder-presence` plan/write/sync/review/live; platform profile files incl. `setup-checklist.md` and `operating-guide.md`; dossier § Platform profile & listings with Account types and Ranking & conversion signals | `skills/bidder-presence/skill.md`; dossiers |
| C5 | Goal 2 surface today: `@bidder-match` (fit rubric, bridges) and `@bidder-offer` (write/review/revise/followup/interview) bound by the offer standard and the winning playbook T1–T25 | `skills/bidder-match/skill.md`; `skills/bidder-offer/skill.md`; `standards/20261220-OFFER-STANDARD.md`; `concepts/winning-playbook/README.md` |
| C6 | Quality checks today are structural (files, sections, tokens) and pass/fail audits; there is no graded score for a platform profile or an offer | `scripts/framework-verify.sh`; `skills/bidder-offer/skill.md` § Coherence audit |
| C7 | Platform facts are partly verified: account types and ranking signals checked 2026-12-20; several remain `unknown` (Malt, PeoplePerHour, Truelancer, Twine business accounts); many field limits `estimated` | dossiers § Platform profile & listings |
| C8 | Framework engineering uses Agent OS as a thin client; engineering memory in `.work/` | `.cursorrules` § Agent OS integration; `.work/` |

### Inferences (plausible, not proven)

| # | Inference |
|---|-----------|
| I1 | "Optimal setup" means a measurable target per platform (a graded setup score with ranked fixes), not only a complete checklist. **Inference** |
| I2 | "Best offers" means offers graded against a rubric and improved on the weakest dimension before the operator submits, plus learning from tracker outcomes. **Inference** |
| I3 | Competitor/market input (what ranks on the platform today) is the largest missing input for both goals; the framework cannot browse platforms itself, so the operator pastes it. **Inference** |

### Unknowns (decide with stakeholders)

| # | Unknown | Where tracked |
|---|---------|---------------|
| K1 | Whether repository CI should run the verifier on every push | `.work/plans/UNKNOWNS.md` U2 |
| K2 | Whether non-Claude clients load both skill registries as configured | `.work/plans/UNKNOWNS.md` U3 |
| K3 | Whether to add more platforms later (needs an owner decision per ADR 001) | `.work/decisions/20261220-001-platform-registry.md` |

## Product scope (v1)

### In scope

1. **Platform setup excellence (goal 1):** for each registry platform and each profile kind, the framework produces the strongest setup the platform allows — account type, every ranking-relevant field, listings where the platform sells packages — grades it, ranks the fixes, and walks the operator through applying them.
2. **Market research input:** the operator pastes what ranks on a platform (search results, top profiles, competitor gigs); the framework turns it into keywords, observed price bands and positioning gaps used by setup and offers.
3. **Offer excellence (goal 2):** every offer shape (bid, inbound reply/quote, listing change) graded against a rubric, improved on its weakest dimension, priced with a stated position against observed competition, and fed by patterns that won before.
4. **Platform expertise upkeep:** dated, sourced platform facts with a freshness rule so the expertise does not silently rot.
5. **Evaluation:** fixtures and checks that show the guidance works, beyond structural verification.

### Out of scope (v1)

- Logging in to, scraping, or posting on any platform (the operator publishes and submits — `.cursorrules` § Data loss & destructive operations, "Contact a client").
- Platform APIs (Upwork GraphQL, Freelancer REST) — future capability per `concepts/platform-adaptation/README.md` § Discovery.
- New platforms without an owner decision (ADR 001).
- Any real profile or client data in this framework repository.

## Non-functional expectations

- **Honesty:** no invented facts, clients, metrics or reviews; volatile facts carry `checked <date>` / `estimated` / `unknown`.
- **Operator control:** guidance and drafts only; never publish, send or log in.
- **Verifiability:** every new contract gets a `framework-verify.sh` check and a planted-defect self-test.
- **Portability:** works for any agent that reads project files (Cursor, Claude Code, Codex, OpenCode).
- **Clarity:** operator handoff and document clarity contracts on every output.

## How `.cursorrules` applies

Bidder OS domain work follows the Bidder OS rules (identity, protected files, data privacy, change safety). Engineering work on the framework follows the Agent OS integration block (`.work/` memory, touch scope, blast radius) and the shared axioms. Protected framework files change only with same-message owner approval.

## Traceability

| Goal | Master plan FRs | Milestones |
|------|-----------------|------------|
| G1 platform setup excellence | FR1–FR5 | M1, M2 |
| G2 offer excellence | FR6–FR9 | M2, M3 |
| Evaluation of both | FR10 | M4 |

## Next action

Owner confirms scope, then `@plan-verify brownfield`.
