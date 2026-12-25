---
name: bidder-match
description: >-
  Score an opportunity against one or more certified profiles and decide
  whether to bid. Modes: score (fit rubric + creative-bridge hypotheses,
  writes fit.md), decide (bid | pass | bridge-bid; promotes the
  opportunity stage), status (read-only). Requires the global
  profiles-ready gate for score/decide. Rubric and bridge patterns:
  concepts/opportunity-fit/README.md. Creative bridging rules are
  binding: bridge from transferable capabilities, frame gaps honestly,
  never invent proof.
---

# bidder-match

**Purpose:** Decide *whether* and *from which profile* to bid — before any words are written. A bad bid costs connects, reputation, and time; a missed good bid costs nothing but regret. This skill makes the call on evidence.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (fit.md opens with a Status/Needs header).

Rubric source (binding): `concepts/opportunity-fit/README.md`.

---

## I0 — Load and gate pre-check

**Step 0 — load the data. Do this first, before opening any opportunity file.** If the project has the Bidder MCP (a `bidder` entry in `.mcp.json` or `opencode.json`), the opportunity may also live in an app's database, and the files alone can be out of date or incomplete. Call `bidder_status`; with mode `database`, then call `get_opportunity`.

Use what only the database holds: team comments, the workspace's platform fee (it replaces the dossier's fee in every floor test), earlier AI results and findings, links, private marks. After writing, call `sync` with the id and report any open problem. Rules for every mode, tool and error: `concepts/opportunity-store/README.md`. No `bidder` entry → work on the files. An app that runs this skill itself has already loaded everything and skips this step. Otherwise every report starts with `Data: database` or `Data: files` (or `stopped` / `unknown` with the reason).

Read `.work.bidder/gates.md`. `profiles-ready` counts as met only when its `**Status:**` starts with `PASS`.

Not met → stop:

```text
BLOCKED (prerequisite): profiles-ready not confirmed
  Required state: .work.bidder/gates.md with profiles-ready PASS
  Current state: <what was found>
  To proceed: @bidder-profile create - <source>, then @bidder-profile audit
```

Also require `opportunities/<opp-id>/brief.md`; missing → redirect to `@bidder-intake ingest`.

**Presence warning (never blocks):** read `profiles/platforms/README.md`. If the opportunity's platform has no `live` row for any candidate profile, put one line at the top of fit.md and in the report: `Warning: no live <platform> presence recorded — you can't submit there yet. Run @bidder-presence write <platform> <profile-id>, or @bidder-presence live <platform> <profile-id> - <url> if the profile already exists.` Skip for `generic`.

---

## score

1. Load brief, client material in `source/`, the store's database context, and every certified core profile (`profiles/<id>/PROFILE.md`). Shortlist candidate profiles (domain overlap, constraints, pricing posture).
2. Score each candidate on the rubric (0–100), showing the arithmetic:

| Factor | Weight | Notes |
|--------|--------|-------|
| Capability match | 35% | literal overlap with brief deliverables |
| Evidence strength | 20% | proof points that cover the *actual* deliverables |
| Budget/timeline fit | 20% | within pricing posture bands and capacity |
| Competition intensity | 15% | read per motion — `bid`: bids shown, connects; `inbound`: invite = low competition, Fiverr brief ≈ ≤5 offers, Malt request = unknown (partial credit); see the dossier |
| Client quality | 10% | payment verified, history, realistic asks |

3. **Gaps → bridges.** For every deliverable the profile doesn't literally cover, generate bridge hypotheses per `concepts/opportunity-fit/README.md` (adjacent capability, partial scope + disclosed gap, learning-pledge where timeline allows, pivot to a stronger deliverable). Each bridge must name the transferable capability it rests on — no bridge without one.
4. **Timing and channel** (playbook T1–T2): record post age and bid count when shown, and whether it is an invite / inbound request. Invites and inbound requests rank first in the operator's queue; a stale, crowded post is named as a risk.
5. Write `opportunities/<opp-id>/fit.md`: scores per profile, gap list, bridges, recommended profile + bid mode (`literal` | `bridge`), risks. Status header + one `## Next action`.

## decide

`@bidder-match decide <opp-id> - <bid|pass|bridge-bid>`

- **bid / bridge-bid** → stage `qualified` in `opportunity.md`, then the tracker row (`concepts/opportunity-records/README.md` §4); record chosen profile + mode; bridge-bid requires ≥1 honest bridge in fit.md (else BLOCKED with the reason).
- **pass** → stage `passed`; record the reason (below-floor budget, out-of-domain, client quality, capacity) so `@bidder-review monthly` can audit it later.
- Operator override is allowed: `decide ... - bid` when the rubric says pass is fine — record the override in the tracker note. The rubric advises; the operator decides.

## status

Read-only: per opportunity — candidate profiles, score, recommended mode, current stage.

---

## Hard rules

- Score from evidence in PROFILE.md, never from aspiration. `emerging` capabilities count at half weight; `unknown` at zero.
- A bridge that requires inventing a proof point (a fake case study, a certification the operator doesn't hold) is **rejected at generation** — say so in fit.md.
- Constraints (rate floor, concurrency, declined domains) veto before scoring: a vetoed profile gets 0 and a one-line reason. The floor test uses the **net** price after the platform's fee (dossier § Costs & fees; Upwork shows the exact fee on each job) — show the arithmetic in fit.md.
- One bid, one profile. If two profiles could bid, pick the stronger and note the other as fallback in fit.md.

## Anti-patterns

- Scoring against the operator's wishlist instead of the profile.
- Bridges phrased as claims ("experienced with X" when evidence says "adjacent to X").
- Passing without recording a reason (unauditable).
- Promoting `qualified` on score alone — only `decide` promotes.
