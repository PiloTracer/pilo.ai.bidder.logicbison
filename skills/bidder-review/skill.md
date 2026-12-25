---
name: bidder-review
description: >-
  Retrospective and ledger reconciliation. Modes: weekly (reconcile the
  opportunity tracker, update win/loss stats, extract lessons into
  profile-update suggestions), monthly (audit past passes and bridges
  against outcomes — were the calls right?), status (reconcile: demote
  stages/gates whose evidence is missing, then report ledger health,
  stage counts, stale drafts). Requires at least
  one tracker row beyond `captured` for weekly/monthly.
---

# bidder-review

**Purpose:** Close the loop. Bids that were sent, won, or lost are data: they tell you which bridges worked, which passes were wrong, and what to feed back into `@bidder-profile update`. Without this, the system optimizes blind.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (reports are dated records, never rewritten).

---

## I0 — Load and pre-check

**Step 0 — load the data. Do this first, before opening any opportunity file.** If the project has the Bidder MCP (a `bidder` entry in `.mcp.json` or `opencode.json`), the opportunity may also live in an app's database, and the files alone can be out of date or incomplete. Call `bidder_status`; with mode `database`, then call `sync` and `list_opportunities`.

Every mode ends with `sync` when it changed a record. Report open sync problems with the ledger; never settle a conflict here. Team comments (`get_opportunity`) are evidence for lessons. Rules for every mode, tool and error: `concepts/opportunity-store/README.md`. No `bidder` entry → work on the files. An app that runs this skill itself has already loaded everything and skips this step. Otherwise every report starts with `Data: database` or `Data: files` (or `stopped` / `unknown` with the reason).

`opportunities/tracker.md` must have ≥1 row with stage beyond `captured` (qualified/drafted/submitted/won/lost/passed; outcome stages with an outcome note). Missing → status still runs; weekly/monthly redirect with the reason.

---

## weekly

1. **Reconcile the ledger:** rebuild each tracker row from its `opportunity.md` (the record wins, `concepts/opportunity-records/README.md` §4) and report differences. Then verify evidence matches the stage (a `drafted` row needs an offer package in `offers/`; a `submitted` row needs a date note; a `won/lost` row needs an outcome note). Demote stages whose evidence vanished.
2. **Stats:** offers sent this week, win/loss/pending, pass count, bridge-bid count, and the **funnel** per platform from the tracker `Response` column — reply rate, interview rate, close rate (`concepts/winning-playbook/README.md` §1). State sample sizes; below ~5 submitted offers on a platform, call the rate noise. **Speed:** median capture → submit time per platform from the tracker Notes (`captured <date>` · `submitted <date>`), with reply rate split by same-day vs later submission. These dates are recorded by `@bidder-pipeline` and `@bidder-intake`; rows without both dates are counted as `unknown`, never estimated. Targets: `concepts/opportunity-flow/README.md` §6.
3. **Lessons:** for each outcome, one line — what worked, what didn't, which profile/bridge was involved.
4. **Profile feedback:** suggestions for `@bidder-profile update` (e.g. "bridge pattern A won 2/2 — add to voice/proof points"; "passed on budget floor 3× — raise floor"). Suggestions are advisory; the operator approves via the contract close.
5. Write `reports/YYYYMMDD-weekly-review.md` (clarity contract); update UNKNOWNS.md with new questions only.
6. Reconcile `gates.md`: demote `profiles-ready` if its evidence no longer holds.

## monthly

1. **Pass audit:** every `passed` row from the last month — re-score it against what actually happened in similar markets (client data available). Wrong passes get flagged; right passes get confirmed.
2. **Bridge audit:** every bridge-bid — outcome per bridge pattern; which patterns earn promotion into `concepts/opportunity-fit/README.md` (via a `reports/` note the operator can adopt).
3. **Tactic audit:** reply/win rates grouped by the tactic IDs in each offer's `claims-map.md` § Tactics used (playbook §8). Report which tactics co-occur with replies and wins, with sample sizes; recommend adopt / keep testing / drop. Never claim causation from a handful of offers.
3b. **Pattern library:** compare offers that got replies or wins with those that didn't, per platform and motion — openings, proof framing, structure, price position (from each `pricing.md` § Price position), questions, closes, and offer scores vs outcomes. Propose new `.work.bidder/reference/OFFER_PATTERNS.md` rows (status `testing`) and status changes for existing ones (`testing` → `adopted` at 3+ replies/wins and above the platform baseline; → `dropped` when it underperforms), each with opp-ids and sample sizes, under `**Needs your approval:**`. Approved rows are written to `OFFER_PATTERNS.md` (create it from `templates/work/reference/OFFER_PATTERNS.md.template` if an older bootstrap lacks it). Also report whether higher offer scores co-occur with replies — if not, propose a weight review (`standards/20261220-OFFER-STANDARD.md` § Offer score).
4. **Presence check:** inbound volume per platform (invites, briefs, quote requests, orders captured) vs the platform profile index (`profiles/platforms/README.md`) and each profile's last setup score — platforms with live presence but no inbound get a `@bidder-presence review` suggestion (with fresh `@bidder-presence research` first when the newest research is older than 60 days).
5. **Posture check:** pricing posture vs observed win/loss at price points; capacity vs submission volume.
6. Write `reports/YYYYMMDD-monthly-review.md`.

## status

Reconcile, then report. This is the mode the standards name as the reconciler (`standards/20261220-BIDDER-CONVENTIONS.md` § Lifecycle), so it is **not** read-only:

1. Demote any tracker stage whose evidence is missing (`qualified` without `fit.md` → `captured`; `drafted` without any package in `offers/` → `qualified`) and any `profiles-ready` PASS whose cited profile no longer exists. Each demotion is one line in the report with the evidence path checked.
2. Report: gate ledger (PASS/NOT MET per gate), tracker stage counts, stale drafts (>14 days in `drafted` without submission note), profiles with `stale` audit state, platform profiles whose Sync is `stale` (recomputed against the core profile's Certified date and written back to `profiles/platforms/README.md`), presence rows that are `drafted` but not `live`.
3. No report file is written; demotions are the only writes.

---

## Hard rules

- Reports are records: never rewrite a past report; a correction is a new dated report.
- Demotion is mandatory when evidence is missing — a stale PASS is worse than no gate.
- Lesson suggestions never auto-apply to profiles; they are proposals for `@bidder-profile update`.
- Pattern-library rows are written only after operator approval; patterns never contain client names or PII.
- Client PII stays out of reports (use opp-ids).

## Anti-patterns

- Weekly stats without ledger reconciliation (stats built on stale stages).
- Rewriting last month's report.
- Turning lessons into profile edits without operator approval.
