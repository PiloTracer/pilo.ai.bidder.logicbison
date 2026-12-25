---
name: bidder-offer
description: >-
  Generate the complete offer package for a qualified opportunity:
  cover letter, screening answers, deliverables/milestones, pricing,
  scope shield, client questions, and a claim-to-evidence map — coherent
  with the chosen profile, adapted to the target platform and project
  type, creative only where evidence allows. Modes: write (full
  package; requires profiles-ready + stage >= qualified), review
  (pre-send checklist incl. AI-artifact scan), revise (operator/client
  feedback -> updated draft), followup (one follow-up message after
  submission), interview (call prep sheet + post-call scope
  confirmation), status (read-only draft pipeline). Every package is
  graded by a 0–100 offer score and improved on its weakest dimension;
  prices state their position against the observed market band; adopted
  patterns from the operator's pattern library are applied. Binding
  rules: standards/20261220-OFFER-STANDARD.md.
---

# bidder-offer

**Purpose:** Produce the artifact the client reads before deciding. It must be specific enough to inspire confidence, honest about what the operator can and can't do, adapted to how this platform expects proposals, and priced from the profile's posture — not from the job's budget ceiling.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (every generated document opens with a Status/Needs header; exactly one `## Next action`).

**Playbook:** `concepts/winning-playbook/README.md` — tactic IDs T1–T25. `write` applies §3 tactics that fit the platform and records the IDs; `followup` and `interview` implement §4–§5.

**Lead-facing floor (binding):** an offer is the highest-stakes artifact a client reads before committing money. Everything `write`/`review` produce is bound by `standards/20261220-OFFER-STANDARD.md` § Lead-facing artifacts, including the cover letter, screening answers, milestone copy, and pricing table. Run the AI-artifact scan before delivery and report that it ran and what it found. Never claim output is "undetectable" or "AI-proof".

---

## I0 — Load and gate pre-check

**Step 0 — load the data. Do this first, before opening any opportunity file.** If the project has the Bidder MCP (a `bidder` entry in `.mcp.json` or `opencode.json`), the opportunity may also live in an app's database, and the files alone can be out of date or incomplete. Call `bidder_status`; with mode `database`, then call `get_opportunity`, and `get_offer` for the offer you work on.

Use what only the database holds: team comments, the workspace's platform fee (it replaces the dossier's fee in every floor test), earlier AI results and findings, links, private marks. **Saving:** with mode `database`, every step below that writes under `{OFFER}` means `create_offer` or `save_offer`, never a file edit; the app writes the files. `opportunity.md` is still a file, followed by `sync`. Report any open problem. Rules for every mode, tool and error: `concepts/opportunity-store/README.md`. No `bidder` entry → work on the files. An app that runs this skill itself has already loaded everything and skips this step. Otherwise every report starts with `Data: database` or `Data: files` (or `stopped` / `unknown` with the reason).

1. `.work.bidder/gates.md`: `profiles-ready` must be `PASS`.
2. `opportunities/<opp-id>/opportunity.md`: stage must be `qualified` or later for `write`; `review`/`revise` require an existing offer package; `followup`/`interview` require stage `submitted` (or `drafted` for `interview` on `inbound` opportunities, where the call often comes before the quote).

Either missing → stop:

```text
BLOCKED (prerequisite): <profiles-ready | opportunity qualified> not confirmed
  Required state: <state>
  Current state: <what was found>
  To proceed: <command>
```

**Which offer:** an opportunity can hold several offers. `{OFFER}` is `opportunities/<opp-id>/offers/<offer-id>/`; `concepts/opportunity-records/README.md` §3 says which one a command means. Every mode takes an optional `<offer-id>` after `<opp-id>`; `write <opp-id> new - <name>` adds a scenario. A `sent` offer is frozen: changes go into a new offer based on it.

Load: the record, brief.md, client material in `source/` (screening questions and the client's words are checked against it), other offers of this opportunity, fit.md (chosen profile + bid mode + bridges), the chosen core profile `profiles/<id>/PROFILE.md` (capabilities, proof points, pricing posture, voice), its platform profile `profiles/platforms/<platform>/<id>/` when one exists (the offer must stay consistent with the public headline, rate and portfolio the client will open), `.work.bidder/reference/PLATFORM_NOTES.md` if present, the newest `profiles/platforms/<platform>/<id>/research/` file if any (price band, keywords), and `.work.bidder/reference/OFFER_PATTERNS.md` (`adopted` patterns for this platform and motion).

**Presence warning (never blocks):** if `profiles/platforms/README.md` has no `live` row for this platform and profile, repeat the warning from `@bidder-match` in the report — the package can be written, but the operator can't submit it until the platform profile is live.

---

## write — Generate the offer package

### 1. Adapt to platform & project type

Per `standards/20261220-OFFER-STANDARD.md` § Platform adaptation: length, structure, tone, pricing presentation, and which fields the platform actually renders. Project type (build vs integrate vs consult vs content) drives the deliverable framing.

**Motion selects the package shape** (brief.md records it; registry § Sales motions):

| Motion | Client-facing text in `cover-letter.md` | `pricing.md` holds |
|--------|------------------------------------------|---------------------|
| `bid` | Proposal per the platform's length norm | Bid fields: fixed total + milestones, or hourly rate + estimated hours |
| `inbound` | Reply to the invite/message/request: short, the client's words back, 1–3 scoping questions, proposed next step | The quote in the platform's structure: Fiverr custom offer (price, delivery days, revisions, extras); Malt quote (days × daily rate, or fixed); Upwork invite (as `bid`) |
| `listing` | Answer to a buyer asking to change a published package: what's covered, what would be added, the delivery impact, and exactly **one** scoping question (further questions stay in `questions.md` for the operator) | The extra/upgrade priced from the band — never a discount on the listed package |

Every motion keeps the full internal package (`deliverables.md` scope shield, `questions.md`, `claims-map.md`), even when the client-facing text is three lines. At write time, load the platform dossier `concepts/platform-adaptation/platforms/<slug>.md` (registry: `concepts/platform-adaptation/README.md`) for mechanics, red flags, and adaptation rules, and the platform's example for shape (`examples/platforms/kit-EXAMPLE-<slug>.md`, or the full Upwork/Fiverr examples; not binding); `reference/PLATFORM_NOTES.md` dated entries override both.

### 2. Build the package

All files under `{OFFER}`, starting with the record `offer.md` (`concepts/opportunity-records/README.md` §3, status `in-progress`):

| File | Content |
|------|---------|
| `cover-letter.md` | The pitch. Opens with the client's problem **in their words**; states the approach; names the strongest evidence-backed proof point; for `bridge` bids, an honest bridge paragraph (per § Creative bridging); closes with a low-friction next step. Length per platform norm. |
| `screening-answers.md` | Verbatim answers to every screening question; each answer cites the profile capability/proof point behind it. |
| `deliverables.md` | Scope table: deliverable · what's included · acceptance criteria. **Out-of-scope list** (scope-creep shield). Milestones with dates derived from the client's timeline and the profile's concurrency constraint. |
| `pricing.md` | Price from the profile's pricing posture — the band for this engagement type, floored by the walk-away number. Presentation format per platform (fixed / hourly / milestone breakdown). Never anchor to the client's budget ceiling; price the work, note flexibility. When the budget is unknown or tight, 2–3 scope options (core / recommended / extended), each priced from the band (playbook T11); a short paid first milestone where the platform supports milestones (T10). Net-of-fee arithmetic shown. Ends with `## Price position` (offer standard § Price position): band source + date, below / within / above, reason. |
| `questions.md` | 2–4 genuine questions that show engagement with the brief (never filler). |
| `claims-map.md` | Every claim in the package → the PROFILE.md evidence path or proof point behind it. Rows tagged `evidenced` or `assumption`. `assumption` rows must be phrased as assumptions in the client-facing text. Ends with `## Tactics used`: the playbook IDs applied (e.g. `T5 T6 T7 T8 T9 T10`), then `## Patterns used`: pattern-library IDs applied, or `none` — `@bidder-review` measures both. |

### 3. Creative bridging in the offer

When fit.md bid mode is `bridge`:

- The bridge paragraph names the **transferable capability** the bridge rests on and states the gap plainly ("I've done the X side extensively; for the Y side I'd start from Z and validate in week 1").
- Prefer the **adjacent-solution** pattern: re-scope the deliverable to the strongest evidence-backed version, and say why that version serves the client's actual goal.
- Never phrase a gap as a capability. Never promise a certification or result mid-project that the timeline can't verify.
- If no honest bridge exists for a required deliverable, stop and hand back to `@bidder-match decide` — an offer cannot paper over a hard gap.

### 4. Voice pass

Rewrite against the profile's voice rules (tone, signature phrasing, banned phrases, language). The cover letter must read like the operator wrote it, not like a template.

### 5. Coherence audit (before delivery)

Run the offer-standard checklist:

| # | Check |
|---|-------|
| 1 | Every claim row in claims-map.md is `evidenced` or honestly phrased `assumption` |
| 2 | Pricing within posture bands; **net after the platform fee** ≥ walk-away floor (arithmetic shown in `pricing.md`) |
| 3 | Out-of-scope list present |
| 4 | Platform format/length respected |
| 5 | Screening questions all answered, none paraphrased away |
| 6 | Client's problem quoted or closely mirrored in the opening |
| 7 | AI-artifact scan run (generic filler, hedge-stacking, "delve/unleash/leverage"-class phrasing); findings reported |
| 8 | No client PII, no invented names/testimonials |
| 9 | Specificity test (playbook T6): the cover letter names details only this brief contains; it could not be sent to another job unchanged |
| 10 | Opening two lines = problem mirror + most relevant evidenced result (T5); `## Tactics used` and `## Patterns used` present |
| 11 | `pricing.md` has `## Price position` (band source + date and position, or "no market band") |

Any fail → fix and re-run; a third fail on the same check stops with the finding surfaced to the operator.

### 6. Offer score and weakest-first rewrite

Grade the package per `standards/20261220-OFFER-STANDARD.md` § Offer score: O1–O8 with points and a reason citing `offers/<offer-id>/<file>:L<n>`, the arithmetic, the band. Rewrite the dimension with the most points recoverable, re-run the coherence audit, re-score once. Write the final score table to the top of `claims-map.md` under `## Offer score` (draft → final). A score in the `rewrite` band is never presented as ready to send.

### 7. File & report

- `offer.md`: status → `in-review`, with price and offer score. `final`, `selected` and `discarded` are the operator's.
- `opportunity.md` stage → `drafted`, then the tracker row. A stage already past `drafted` stays.
- Report per contract: what was generated (paths), audit result, offer score (draft → final) and band, price position, and the immediate next action (`@bidder-offer review <opp-id>` or submit).

## review — Pre-send checklist

Re-run the § coherence audit on the existing package; report `[PASS]/[FAIL]` per check with evidence, then the offer score (O1–O8, arithmetic, band) and the single change worth the most points. Fixes are proposed, applied only with operator approval (`**Needs your approval:**` with `path:L<n>` cites).

## revise — Update after feedback

Input: client/operator feedback text. Apply changes to the package; re-run the coherence audit (feedback can break coherence — e.g. a client asks for something out of scope or below floor; surface it, don't silently comply). For a `sent` offer, write the revision as a new offer (`Based on:` the sent one) and leave the sent files unchanged. The stage does not move: a `drafted` row stays `drafted`, and a `submitted` row (the client came back after submission) stays `submitted`.

## followup — one follow-up after submission

`@bidder-offer followup <opp-id>`

1. Check the dossier: if the platform doesn't let a freelancer message the client before the client responds, stop and say so — never suggest a workaround.
2. Check the tracker: if a follow-up was already sent with no reply, stop — one unanswered follow-up is the limit (playbook T13).
3. Write `{OFFER}followup.md`: ≤60 words, adds one new useful thing (an answer to the scoping question, a relevant detail, a small insight), no guilt or urgency. Voice pass + AI-artifact scan.
4. Report; the operator sends it and notes `followup <date>` in the record's notes block.

## interview — call prep and confirmation

`@bidder-offer interview <opp-id> [- <client's message or call notes>]`

- **Before the call** → `{OFFER}call-prep.md`: agenda (≤5 lines), the 3 scope questions that matter, risks seen in the brief, the proof point to show, price options from `pricing.md` (core / recommended / extended), the walk-away line (floor, scope items that can't be cut), and how to close (next step + timeline). Playbook T15, T17.
- **After the call** (notes given) → `{OFFER}scope-confirmation.md`: short message restating scope, acceptance criteria, milestones, price, start date — for the operator to send before the contract (T16). Anything agreed that breaks the floor or adds unpriced scope is surfaced under `**Needs your approval:**`, never silently accepted.
- Operator sets the record's `Response` to `interview`.

## status

Read-only: drafted offers, audit state, time since drafted (stale drafts), submitted outcomes from the tracker.

---

## Hard rules

- Price from posture, floor honored; a below-floor job is a match decision, not an offer problem.
- The operator submits manually; this skill never posts, sends, or messages a client.
- Every document follows the clarity contract; no `REPLACE:*` tokens survive into a delivered package.
- Revise never rewrites the client's words in screening questions.

## Anti-patterns

- Generic opener ("I am an experienced developer with X years…") — start from the client's problem.
- Bridging by claiming experience the profile doesn't evidence.
- Pricing at the client's stated max instead of the work's value band.
- Shipping without the claims-map (unverifiable coherence).
- Marking the package `Approved` — only the operator approves; the skill marks `In review`.
- A score without its arithmetic, or `send` while an audit check fails.
- Justifying a price only by what competitors charge.
