# Bidder Conventions

Binding conventions for the Bidder OS framework and all `bidder-*` skills.

## Lifecycle

Bidder OS has one **global gate** and one **per-opportunity stage machine**.

```text
GLOBAL GATE:  profiles-ready            (recorded in .work.bidder/gates.md)

OPPORTUNITY:  captured → qualified → drafted → submitted → won | lost | passed
              (recorded in .work.bidder/opportunities/<opp-id>/opportunity.md,
               summarised in opportunities/tracker.md)
```

A gate/stage counts as reached only when its `**Status:**` (or record `Stage` label) carries the exact token; trailing commentary is fine, `NOT MET`, `Draft`, or an empty cell are not.

**One writer per gate/stage.** This is binding: a second writer makes the ledger unverifiable.

| State | Promoted by (only writer) | Evidence required |
|-------|---------------------------|-------------------|
| `profiles-ready` | `@bidder-profile audit` | ≥1 profile passing all 7 audit checks in `20261220-PROFILE-STANDARD.md` |
| platform profile `drafted` (per platform × core profile; `profiles/platforms/README.md`) | `@bidder-presence write\|sync` | `profiles/platforms/<platform>/<profile-id>/` passes the audit in `20261220-PLATFORM-PROFILE-STANDARD.md` |
| platform profile `live` | `@bidder-presence live` (operator-stated) | public URL recorded |
| platform profile sync `current`/`stale` | recomputed by `@bidder-review status` / `@bidder-presence status`; `@bidder-presence sync` restores `current` | `Source audit` equals the core profile's Certified date |
| `captured` | `@bidder-intake ingest` | `opportunity.md` + `brief.md` + `source/` exist |
| `qualified` | `@bidder-match decide - bid\|bridge-bid` | `fit.md` exists; bridge-bid needs ≥1 honest bridge |
| `drafted` | `@bidder-offer write\|revise` | an `offers/<offer-id>/` package passes the coherence audit |
| `submitted` | operator (record edit, `@bidder-pipeline sent`, or stated to `@bidder-review`) | record notes with submission date |
| `won`/`lost`/`passed` | operator, reconciled by `@bidder-review weekly` | outcome reason in the record |

**Demotion is mandatory.** A state whose evidence no longer holds is set back — `@bidder-profile audit` demotes `profiles-ready`; `@bidder-review status` reconciles both ledgers. A stale PASS is worse than no gate.

## Document naming

| Type | Pattern | Location |
|------|---------|----------|
| Core profiles (personal / business) | `PROFILE.md` (+ `evidence/`); index `README.md` | `<project>/profiles/<profile-id>/` — project root, not `.work.bidder/` |
| Opportunity record and files | `opportunity.md`, `brief.md`, `fit.md`, `offers/<offer-id>/` (format: `concepts/opportunity-records/README.md`) | `.work.bidder/opportunities/<opp-id>/` |
| Stage summary | `tracker.md` | `.work.bidder/opportunities/` |
| Platform profiles + their index | `README.md`; `<platform>/<profile-id>/` (`PLATFORM_PROFILE.md`, `profile-copy.md`, `listings.md`, `setup-checklist.md`, `operating-guide.md`, `claims-map.md`) | `<project>/profiles/platforms/` |
| Gate ledger | `gates.md` | `.work.bidder/` |
| Handoff | `HANDOFF.md` | `.work.bidder/context/` |
| Plans | `plan_<topic>.md`, `NEXT.md`, `UNKNOWNS.md` | `.work.bidder/plans/` |
| Research | `research_<topic>.md` | `.work.bidder/research/` |
| Drafts | `draft_<topic>.md` | `.work.bidder/drafts/` |
| Reports of record | `YYYYMMDD-<topic>.md` | `.work.bidder/reports/` |

**Plan vs report (binding).** Plans are forward-looking and get superseded (`plans/`). Reports record measured work and are never rewritten (`reports/`); corrections are new dated files.

**IDs (binding).** Opportunity ids: `<platform>-<YYYYMMDD>-<slug>`. Profile ids: kebab-case domain/seniority scopes (`senior-backend`, `tech-writing`).

## Core operating principles

1. **Profile before pitch.** Offers are built from certified profiles, never from thin air or the job post alone.
2. **Evidence over opinion.** Capability claims cite evidence paths; outcome claims carry `measured|estimated|assumption|unknown` tags.
3. **One bid, one profile.** Every bid names exactly one profile; fallback profiles are noted in `fit.md`, never mixed into one offer.
4. **Creative, never fictional.** Gaps are bridged from transferable capabilities and stated honestly; inventing proof is a stop condition.
5. **Platform-adapted.** Format, length, tone, and pricing presentation follow `20261220-OFFER-STANDARD.md` § Platform adaptation.
6. **Operator submits.** No skill posts, sends, or messages a client; submission is logged, not executed.
7. **Truth before speed.** Never claim completion when the tracker shows gaps.

## Gate discipline

- Gated skills read `gates.md` + `tracker.md` in their own I0 pre-check; they do not rely on `bidder-director`.
- Presence is advisory for match/offer: they **warn**, never block, when the opportunity's platform has no `live` platform profile row.
- **Two trees in a project:** `profiles/` (core + platform profiles — the operator's public identity) and `.work.bidder/` (pipeline memory). Both live in the operator's project; neither lives in the Bidder OS source. A project still on the legacy layout (`.work.bidder/profiles/`, `.work.bidder/platforms/`) is migrated with `@bidder-profile migrate` before any profile work.
- Gate-exempt: `bidder-intake` (all modes), `bidder-session`, `bidder-bootstrap`, `bidder-deploy-basic`, `bidder-profile` (it produces the gate), and every `status` mode.
- Blocked output shape is fixed (see `skills/SKILL_DEPENDENCIES.md`): `BLOCKED (prerequisite): …` with required state, current state, and the command to proceed.
