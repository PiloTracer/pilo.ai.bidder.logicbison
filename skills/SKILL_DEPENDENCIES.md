# Skill Dependencies & Prerequisite Gates

## Gate model

Bidder OS has **one global gate** and **one per-opportunity stage machine**.

```text
bidder-bootstrap init          (scaffold only — no gates)
       │
       ▼
bidder-profile create/update   ← reads operator material (docs, repos, PDFs, notes)
       │
       │  Produces: profiles/<id>/PROFILE.md + evidence/   (project root; Kind: personal | business)
       ▼
bidder-profile audit           ONLY writer of the global gate
       │
       │  Gate: profiles-ready  (≥1 profile passes the profile-standard audit)
       ▼
bidder-presence plan/write/research/sync/review requires profiles-ready (setup/live/status ungated)
       │
       │  Produces: plans/plan_presence.md · profiles/platforms/<platform>/<profile-id>/ (incl. setup score, setup-checklist, research/) · platform profile index (drafted → live by operator; sync current/stale)
       ▼
bidder-intake ingest           ungated — capture can happen before profiles exist
       │
       │  Produces: opportunities/<opp-id>/opportunity.md + brief.md · stage: captured
       ▼
bidder-match score/decide      requires profiles-ready
       │
       │  Produces: fit.md · stage: qualified (bid) | passed
       ▼
bidder-offer write             requires profiles-ready + stage ≥ qualified
       │
       │  Produces: offers/<offer-id>/ package · stage: drafted
       ▼
operator submits               stage: submitted (logged in opportunity.md, or via @bidder-pipeline sent)
       │
       ▼
bidder-review weekly/monthly   requires ≥1 tracked row beyond captured
       │
       └── feeds back into bidder-profile update (win/loss lessons)
```

### Ungated by design

`bidder-session`, `bidder-bootstrap`, `bidder-deploy-basic`, `bidder-intake`, every skill's `status` mode, and `bidder-director` routing run without a gate. Intake is ungated so an opportunity is never lost while a profile is still being built; match/offer then catch up.

`bidder-pipeline` has no gate of its own: it orchestrates intake → match → offer, and each step runs the invoked skill's I0 unchanged. Without `profiles-ready`, a run still captures the job and then stops with the BLOCKED report. Its `today` and `status` modes are read-only.

## Data access

Skills that read or write opportunities reach a companion app only through the Bidder MCP (`concepts/opportunity-store/README.md`). It changes no gate: a stage or `profiles-ready` is promoted by the same skill as before.

## Global gate ledger

| Gate | Ledger location | Promoted by (only writer) | Evidence required |
|------|-----------------|---------------------------|-------------------|
| `profiles-ready` | `.work.bidder/gates.md` | `@bidder-profile audit` | ≥1 `profiles/<id>/PROFILE.md` with every capability row citing an evidence path that resolves, proof points dated, pricing posture filled |

A gate counts as met only when its `**Status:**` value starts with the word `PASS`. Demotion is mandatory: `@bidder-profile audit` demotes `profiles-ready` when the evidence no longer holds, and `@bidder-review status` reconciles the ledger.

## Opportunity stage machine

Recorded in each `.work.bidder/opportunities/<opp-id>/opportunity.md` and summarised in `opportunities/tracker.md` (format and write order: `concepts/opportunity-records/README.md`):

```text
captured → qualified → drafted → submitted → won | lost | passed
```

| Stage | Promoted by (only writer) | Evidence |
|-------|---------------------------|----------|
| `captured` | `@bidder-intake ingest` | `opportunity.md` and `brief.md` exist with source material in `source/` |
| `qualified` | `@bidder-match decide - bid` (or `bridge-bid`) | `fit.md` exists with a fit score and, for bridge-bid, at least one honest bridge |
| `drafted` | `@bidder-offer write` (or `revise`) | at least one `offers/<offer-id>/` package passes the offer-standard coherence audit |
| `submitted` | operator (record edit, stated to `@bidder-review`, or `@bidder-pipeline sent` — which records the operator's own statement, never a platform action) | record notes hold the submission date/platform (`submitted <date>`) |
| `won` / `lost` / `passed` | operator, reconciled by `@bidder-review weekly` | outcome reason in the record |

The operator, or an app acting for them, may edit the records directly; skills reconcile rather than overwrite. `tracker.md` is rebuilt from the records. A stale stage is demoted by `@bidder-review status`, never left as-is.

## Two-layer enforcement

Every gated skill self-verifies the ledger in its own I0 pre-check, and `bidder-director` checks before routing. Neither layer is the only one.

| Skill | Gate its I0 enforces | Ungated modes |
|-------|---------------------|---------------|
| `bidder-match` | `profiles-ready` (score/decide) | `status` |
| `bidder-offer` | `profiles-ready` + stage ≥ `qualified` (write); an existing `offers/<offer-id>/` package (review/revise); stage `submitted` for followup/interview (`drafted` allowed for interview on `inbound`) | `status` |
| `bidder-review` | ≥1 tracker row beyond `captured` (weekly/monthly) | `status` |
| `bidder-presence` | `profiles-ready` (plan/write/research/sync/review) | `setup`, `live`, `status` |
| `bidder-intake` | — | all |
| `bidder-pipeline` | none of its own — each step runs the invoked skill's I0 (intake ungated; match/offer gated); `sent` requires stage `drafted` | `today`, `status`, and capture inside `run`/`triage` |
| `bidder-profile` | — (audit is the promoter, not a consumer) | all |
| `bidder-session`, `bidder-bootstrap`, `bidder-deploy-basic` | — | all |

---

## Operator handoff contract

Every operator-facing response that completes a task must close so the
operator can see — without asking — what, if anything, they must do next.
Every `skills/<id>/skill.md` references this contract, and every
operator-facing report template closes with Form A or Form B.

1. **Terse output.** Report only what changed and what's needed next. No
   restating the task, no filler, no unrequested rationale.
2. **Approvals** go under `**Needs your approval:**` as a numbered list —
   one decision per item, each citing the exact `path:L<n>` to review.
3. **Questions** go under `**Needs your answer:**` as their own numbered
   list — each self-contained, never mixed with decisions.
4. **Exactly one `**Next step:**`** — the immediate command or action in the
   exact syntax to run/type. If several sequential actions exist, present
   only the immediate one.
5. **Form A (nothing needed):** close with a single line, e.g.
   `Next: nothing - work complete`. Do not render empty sections.
6. **Form B (input needed):** `**Needs your approval:**` and/or
   `**Needs your answer:**`, then `**Next step:**`. Omit any section that
   has nothing in it.
7. Report-template sections ("Follow-ups", "Remaining", "Recommended next")
   never substitute for this close — any operator-required approval or
   question inside them must also appear in the labeled closing sections.

Enforcement: `scripts/framework-verify.sh` hard-fails when a skill.md does
not reference this contract.

---

## Document clarity contract

Every generated document (profile, brief, fit sheet, offer draft, report,
review) must make it immediately obvious what it is, what state it is in,
and what — if anything — the reader must do next. Every doc-generating
`skill.md` references this contract.

1. **Status/Needs header (≤4 lines).** Every document opens with:
   - **What** this is (one sentence).
   - **Status** — `Draft` | `In review` | `Approved` | `Superseded` (+ date).
   - **Needs** — one line: the decision or review required, or `none`.
2. **Brevity.** No boilerplate or filler; every section informs a decision
   or an action; the first 5 lines carry the gist.
3. **Exact references.** Claims cite `path:L<n>` (repo-relative);
   quantitative claims are tagged `measured` | `estimated` | `assumption` |
   `unknown`.
4. **Decisions and Open questions in separate lists.** Numbered, each
   self-contained, never mixed, never buried in prose.
5. **Exactly one `## Next action`.** Documents that require follow-through
   end with a `## Next action` section holding one action in the exact
   syntax to run/type. If nothing is needed, one line instead:
   `Next action: none — <reason>`.
6. **No leftover scaffolding.** `REPLACE:*` tokens and instructional
   comments must be stripped or filled before a document is presented as
   complete. Never render an empty or placeholder section.

Enforcement: `scripts/framework-verify.sh` hard-fails when a doc-generating
skill.md does not reference this contract.
