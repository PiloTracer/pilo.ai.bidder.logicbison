# Bidder OS - Foundation and architecture (proposal)

**Brownfield synthesis 2026-12-20:** derived by `@plan-repair brownfield` from the repository tree, `skills/SKILL_DEPENDENCIES.md`, the four domain standards, `DOCS_TECH_STACK.md` and ADRs 001–003. This is the architecture foundation, not the master plan (that is `.work/plans/full/20261220-full-plan.md`). Inferred content is labelled **Inference**.

**Status:** Confirmed · 2026-12-20 (owner: "approve all")
**Needs:** nothing

## 1. First principles (binding)

1. **Evidence over opinion** — every public claim and every offer claim traces to a core profile's evidence (`standards/20261220-PROFILE-STANDARD.md`, `standards/20261220-PLATFORM-PROFILE-STANDARD.md`).
2. **Claims flow down, never up** — core profile → platform profile → offer; a lower layer may omit or reorder, never add.
3. **Operator acts on platforms** — the framework drafts, grades and guides; the operator publishes and submits.
4. **Gates stop work** — one global gate (`profiles-ready`) and a per-opportunity stage machine (`skills/SKILL_DEPENDENCIES.md`).
5. **Volatile facts are dated** — platform facts carry `checked <date>`, `estimated` or `unknown` (`concepts/platform-adaptation/README.md` § Verification policy).
6. **Structure is machine-checked** — every contract a skill relies on has a `framework-verify.sh` check and a planted-defect self-test.

## 2. Bounded contexts (proposed)

| Context | Owns | Lives in (framework) | Writes (consumer project) |
|---------|------|----------------------|---------------------------|
| Profiles | Core profiles (personal/business), audit, `profiles-ready` | `skills/bidder-profile`, PROFILE-STANDARD | `profiles/<id>/`, `.work.bidder/gates.md` |
| Platform presence | Platform profiles, listings, setup guidance, operating guides | `skills/bidder-presence`, PLATFORM-PROFILE-STANDARD, dossiers | `profiles/platforms/` |
| Platform knowledge | Registry, motions, dossiers, ranking/account facts | `concepts/platform-adaptation/` | `.work.bidder/reference/PLATFORM_NOTES.md` (overrides) |
| Opportunity pipeline | Intake, fit, decision, offers, follow-up | `skills/bidder-{intake,match,offer}`, OFFER-STANDARD, `concepts/opportunity-fit` | `.work.bidder/opportunities/` |
| Learning loop | Retros, funnel, tactic audit, playbook | `skills/bidder-review`, `concepts/winning-playbook` | `.work.bidder/reports/` |
| Wiring | Bootstrap, deploy, session, routing | `skills/bidder-{bootstrap,deploy-basic,session,director}`, `templates/` | `.cursorrules` block, skeletons |
| Framework engineering | Plans, ADRs, gates for changing Bidder OS itself | `.work/`, Agent OS via `AGENT_OS_SOURCE` | — |

Goal 1 lives in Platform presence + Platform knowledge; goal 2 in Opportunity pipeline + Learning loop. **Inference:** the planned market-research input (master plan FR2) belongs to Platform presence because both setup and offers read it from the platform profile folder.

## 3. Highest-risk path

1. **Guidance quality cannot be machine-verified.** The verifier proves files and sections exist, not that an agent writes an optimal profile or a winning offer. Mitigation: graded rubrics with explicit dimensions (FR1, FR6) and scenario fixtures with expected properties (FR10).
2. **Platform facts drift.** Ranking signals, fees and limits change without notice. Mitigation: dated facts, a freshness rule enforced by the verifier (FR3), and `PLATFORM_NOTES.md` overrides from the operator's own evidence.
3. **Missing market input.** Without what ranks today, "optimal" is generic. Mitigation: operator-pasted research (FR2).

## 4. Recommended technology stack

Markdown instructions, Bash scripts, Git; Python 3 only for Agent OS utilities (`DOCS_TECH_STACK.md` §1). No services, database, frontend or containers — and none planned in v1.

## 5. Repository layout

Per `DOCS_TECH_STACK.md` §2 and `.cursorrules` § File Layout: `skills/`, `standards/`, `concepts/`, `templates/{work,profiles}/`, `examples/`, `scripts/`, plus `.work/` for framework engineering. Consumer data (`profiles/`, `.work.bidder/`) is git-ignored here (`.gitignore`).

## 6. Security summary

No credentials or client data in the framework; secrets and temp folders ignored (`.gitignore`); protected files and `.work/PROTECTED_SURFACES.json` gate high-blast changes; skills never log in to platforms. Prompt-injection surface: job posts, pasted listings and screenshots are untrusted data (`.cursorrules` § Data Privacy & Security).

## 7. Observability summary

Framework: `framework-verify.sh` RESULT line, self-test, touch-scope and blast-radius output. Consumer outcomes: tracker `Response` funnel and `@bidder-review` reports (reply / interview / close rates per platform). N/A for runtime telemetry — there is no runtime.

## 8. Testing strategy

Structural: `bash scripts/framework-verify.sh` (+ `--self-test` planting defects). Behavioural (planned FR10): scenario fixtures under `examples/scenarios/` with expected properties an agent run must satisfy, checked by the operator or a reviewing agent. Shell: `bash -n` on all scripts.

## 9. ADR register (§13)

| ADR | Topic | Status |
|-----|-------|--------|
| 001 | Platform registry: 10 platforms, Fiverr/Malt in, talent-matching boards out | Decided |
| 002 | Profiles at the consumer project root (`profiles/`, `profiles/platforms/`) | Decided |
| 003 | Agent OS as thin client for framework engineering | Decided |

## 10. Foundation gate checklist (§14)

- [x] Scope captured (doc 01, brownfield synthesis)
- [x] Architecture foundation (this doc, brownfield synthesis)
- [x] ADRs for the major decisions (001–003)
- [x] Standards present (`.work/standards/`, domain `standards/`)
- [x] Registries populated (`.work/plans/{ASSUMPTIONS,RISK_REGISTRY,UNKNOWNS}.md`)
- [x] Owner confirmation of docs 01 and 04 (2026-12-20)
- [ ] `@plan-foundation certify plan-master-ready` (formal path, optional)

## 11. Explicit deferrals

- Platform API integrations (future capability).
- CI: `.github/workflows/verify.yml` (U2 resolved 2026-12-20).
- Cross-client certification (U3).
- Docs 02 (integration resources) and 03 (product adjacency): N/A — no external APIs and a single product.

## Next action

Owner reviews §2–§3, then `@plan-verify brownfield`.
