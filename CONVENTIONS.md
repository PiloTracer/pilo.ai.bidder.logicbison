# Bidder OS — Framework Conventions

## Naming conventions

### Skills
- Format: `{prefix}-{role}` in **kebab-case** (lowercase ASCII, hyphens).
- Bidder OS prefix: `bidder-` (e.g. `bidder-profile`, `bidder-intake`, `bidder-offer`).
- Platform profiles: `profiles/platforms/<platform>/<profile-id>/` at the project root (`PLATFORM_PROFILE.md`, `profile-copy.md`, `listings.md`, `setup-checklist.md`, `operating-guide.md`, `claims-map.md`), index `profiles/platforms/README.md`.
- System skills: `bidder-session`, `bidder-bootstrap`, `bidder-deploy-basic`, `bidder-director` (meta-orchestrator: routes, never does the work), `bidder-pipeline` (flow orchestrator: runs intake → match → offer in order and stops at operator decisions; owns no stage except recording the operator's `submitted`).
- Every skill lives at `skills/<id>/skill.md` with YAML frontmatter (`name`, `description`).

### Documents
- Core profiles: `profiles/<profile-id>/PROFILE.md` at the **project root** (not under `.work.bidder/`), with `evidence/` beside it, `Kind: personal | business`. Profile ids are kebab-case (`jane-doe`, `acme-studio`, `senior-backend`).
- Opportunity briefs: `opportunities/<opp-id>/brief.md`. Opp ids: `<platform>-<YYYYMMDD>-<slug>` (e.g. `upwork-20261220-erp-sync`). Platform tokens are canonical slugs: `upwork | freelancer | fiverr | malt | peopleperhour | workana | guru | contra | truelancer | twine | generic` (registry: `concepts/platform-adaptation/README.md`).
- Plans: `plans/plan_<topic>.md`, plus `NEXT.md` / `UNKNOWNS.md`.
- Research: `research/research_<topic>.md`.
- Drafts (pre-opportunity material): `drafts/draft_<topic>.md`.
- Reports of record: `reports/YYYYMMDD-<topic>.md`.

**Plan vs report (binding).** A **plan** is forward-looking and gets superseded: `plans/plan_<topic>.md` with a Status header. A **report** records work already measured and is never rewritten: `reports/YYYYMMDD-<topic>.md`; a follow-up writes a new dated file.

### Profiles (`profiles/`, project root)
- `README.md` — core profile index (personal / business)
- `<profile-id>/` — one core profile + evidence
- `platforms/README.md` — platform profile index (presence ledger)
- `platforms/<platform>/<profile-id>/` — one platform profile per platform × core profile

### Project memory (`.work.bidder/`)
- `gates.md` — readiness ledger (authoritative gate state)
- `opportunities/` — one dir per opportunity (`opportunity.md`, `brief.md`, `source/`, `fit.md`, `offers/<offer-id>/`); labelled-text format: `concepts/opportunity-records/README.md`
- `opportunities/tracker.md` — summary table rebuilt from the opportunity records
- `context/HANDOFF.md` — session handoff
- `plans/NEXT.md` — next actions
- `plans/UNKNOWNS.md` — open questions
- `reference/PLATFORM_NOTES.md` — per-platform submission norms learned in practice
- `reference/OFFER_PATTERNS.md` — offer patterns that worked for this operator (proposed by `@bidder-review monthly`, approved by the operator)
- `research/`, `drafts/`, `reports/` — as above

### Commit messages
- `BID-<n>: description` when a task ref is known, else `type: description` (`feat`, `fix`, `docs`, `chore`).
- Never commit with `type:` format when a ref is known or could reasonably be asked for.
- No `Co-authored-by:` trailers and no agent attribution.

## Core operating principles

1. **Profile before pitch.** No offer is generated from thin air; every offer is built from a certified profile's capabilities and evidence.
2. **Evidence over opinion.** Every capability claim cites an evidence path; every outcome claim is tagged `measured` | `estimated` | `assumption` | `unknown`.
3. **One operator, many profiles.** Profiles partition the operator's work (e.g. by domain or seniority). An opportunity bids from exactly one profile per bid.
4. **Creative, never fictional.** When a profile doesn't literally fit, bridge from transferable capabilities and frame gaps honestly. Inventing proof is always a stop condition.
5. **Platform-adapted.** Offer length, structure, tone, and pricing presentation follow `standards/20261220-OFFER-STANDARD.md` § Platform adaptation.
6. **Truth before speed.** Never claim completion when the tracker shows gaps; demote stale gates.

## Gate discipline

- The only **global** gate is `profiles-ready`, promoted solely by `@bidder-profile audit`.
- Opportunities advance through a **stage machine** recorded in each `opportunity.md` and summarised in `opportunities/tracker.md`: `captured → qualified → drafted → submitted → won | lost | passed`. Each stage has one promoting skill (see `standards/20261220-BIDDER-CONVENTIONS.md`).
- Gated skills read `gates.md` and the tracker in their own I0 pre-check; they do not rely on `bidder-director` having checked first.
- A gate/stage that no longer holds is demoted, never left stale. `@bidder-review status` reconciles the ledger.
