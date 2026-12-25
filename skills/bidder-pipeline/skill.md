---
name: bidder-pipeline
description: >-
  Guided opportunity flow: the operator pastes a job (or several) in any
  format and gets a send-ready, platform-shaped offer, with stops only
  at operator decisions. Modes: run (one job: capture -> fit -> decide ->
  offer -> review -> submit sheet), continue (resume an opportunity at its
  next step, passing the operator's answer), triage (several posts ->
  briefs + quick-screen ranked queue), today (read-only ranked queue of
  what to do now across all opportunities), sent (record the operator's
  submission + follow-up date), status (read-only). Orchestrates
  bidder-intake, bidder-match and bidder-offer without bypassing their
  gates; never submits, messages, or decides for the operator. Flow,
  capture cards and queue order: concepts/opportunity-flow/README.md.
---

# bidder-pipeline

**Purpose:** The operator should only need to say *"here's a job"*. This skill runs the existing pipeline (`@bidder-intake` → `@bidder-match` → `@bidder-offer`) in order. It asks for the job-page signals that matter on that platform, stops where the decision belongs to the operator, and ends with a submit sheet that matches the platform's fields. `today` tells the operator what to do first across every opportunity, so speed doesn't depend on memory.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract**: `submit.md` and the triage report open with a Status/Needs header and end with exactly one `## Next action`.

Binding references: flow, stop points, input card, capture cards, quick screen, queue order and speed targets are in `concepts/opportunity-flow/README.md`. The rubric is in `concepts/opportunity-fit/README.md`, offer rules in `standards/20261220-OFFER-STANDARD.md`, and tactics in `concepts/winning-playbook/README.md`.

---

## I0 — Load and pre-check

**Step 0 — load the data. Do this first, before opening any opportunity file.** If the project has the Bidder MCP (a `bidder` entry in `.mcp.json` or `opencode.json`), the opportunity may also live in an app's database, and the files alone can be out of date or incomplete. Call `bidder_status`; with mode `database`, then call `get_opportunity` for `run`, `continue` and `sent`, or `sync` and `list_opportunities` for `today`, `status` and `triage`.

Syncing is allowed in read-only modes. `run`, `continue`, `triage` and `sent` end with `sync`. With mode `database`, `review-fixes.md` and `submit.md` are saved with `save_offer`; only `sent` changes the `Status` line in `offer.md` itself, because the operator just reported it. An open problem on an opportunity stops its run. Load once per call; the skills this one invokes reuse it. Rules for every mode, tool and error: `concepts/opportunity-store/README.md`. No `bidder` entry → work on the files. An app that runs this skill itself has already loaded everything and skips this step. Otherwise every report starts with `Data: database` or `Data: files` (or `stopped` / `unknown` with the reason).

1. `.work.bidder/opportunities/tracker.md` missing → `To proceed: @bidder-bootstrap init`.
2. **No gate of its own.** Every step runs the invoked skill's I0 unchanged: intake is ungated; match `score`/`decide` need `profiles-ready`; offer `write` needs `profiles-ready` and stage ≥ `qualified`. A failing I0 stops the run at that step with that skill's `BLOCKED (prerequisite)` report, plus `Resume: @bidder-pipeline continue <opp-id>` once unblocked.
3. Read `.work.bidder/gates.md`, `profiles/README.md` and `profiles/platforms/README.md` once per call and reuse them across steps.

---

## Orchestration rules (all modes)

- **Invoke, don't re-implement.** Each step follows the invoked skill's `skill.md` in full: its I0, steps, audits and hard rules. This file adds order, stop points and the submit sheet, nothing else.
- **One writer per stage.** Stages are written only by their owners: `captured` by intake, `qualified`/`passed` by match `decide`, `drafted` by offer `write`. The one exception is `submitted`, recorded by `sent` on the operator's own statement (§ sent).
- **Records first.** Stage, response and notes live in `opportunity.md`; each offer has its own record. "Tracker" below means the record plus its summary row, written as in `concepts/opportunity-records/README.md` §4. Commands take an optional `<offer-id>`; §3 there says which offer is meant without one.
- **Stops are real.** At a stop point the run ends its turn with a Form B close. It never answers a stop point itself.
- **Stops are recorded.** On stopping, append to the tracker Notes `stop: capture-gaps`, `stop: decide` or `stop: review-fixes` (with the date). Remove it when the stop is answered. `continue`, `status` and `today` read open stops from there and from the files on disk, never from chat memory.
- **One report.** A run that passes several steps reports once at the end: one line per step (`step → result → file`), then the stop or the result, then the contract close. The intermediate skill reports are folded into that line list, not repeated.

---

## run — one opportunity, end to end

`@bidder-pipeline run - <job payload> [--follow]`

The payload is anything `@bidder-intake` accepts, including organized text or a text file's path (the input card and its reading rules: `concepts/opportunity-flow/README.md` §2). A payload holding several posts (separated by `---` or `Opportunity:` lines, or an export) → run `triage` instead, and say so in one line.

1. **Capture.** Run `@bidder-intake ingest - <payload>`. This creates the brief, stage `captured`, and `captured <date>` in the Notes.
2. **Capture gaps (STOP 1).** Compare `brief.md` with the critical fields (intake § ingest) and the platform's capture card (concept §3). Ask for a value only when it changes a rubric factor or the floor test. Anything to ask → stop with one numbered `**Needs your answer:**` list (exact field names; "or `unknown`") and `**Next step:** @bidder-pipeline continue <opp-id> - <answers>`. Nothing to ask → go on.
3. **Gate check.** If `profiles-ready` is not PASS: stop. Report the opportunity as safely captured, give the match BLOCKED report and the unblocking command, and `Resume: @bidder-pipeline continue <opp-id>`.
4. **Score.** Run `@bidder-match score <opp-id>`. This writes `fit.md` with the score per profile, gaps, bridges and recommended mode, and the presence warning when there is no live profile on that platform.
5. **Decide (STOP 2).** Present the recommendation in ≤5 lines: score and band, recommended profile and mode, the top risk, and the net-of-fee floor result. Then:
   - With `--follow`, a recommendation of `bid` with a score ≥70, and no veto: run `@bidder-match decide <opp-id> - bid`, record `followed recommendation (--follow)` in the tracker note, and continue.
   - Otherwise stop. `**Needs your answer:** 1. Bid, bridge-bid or pass on <opp-id>? (recommendation: <x>, score <n>)`, `**Next step:** @bidder-pipeline continue <opp-id> - <bid|bridge-bid|pass>`.
6. **Write.** Run `@bidder-offer write <opp-id>`: the package, coherence audit, offer score with the weakest-first rewrite, and stage `drafted`.
7. **Review (STOP 3 when fixes exist).** Run `@bidder-offer review <opp-id>`. If review proposes fixes, write them to `opportunities/<opp-id>/offers/<offer-id>/review-fixes.md` before stopping: clarity header, one row per fix (`F<n>` · `offers/<offer-id>/<file>:L<n>` · current text · proposed text · reason · points recovered), and `## Next action`. Then stop with the same fixes under `**Needs your approval:**` (`F<n>` + `path:L<n>`) and `**Next step:** @bidder-pipeline continue <opp-id> - approve` (all), `- approve F1 F3` (some) or edits. The file is what `approve` refers to, because a later session can't see this chat. Band `send after the top fix`: the top fix is a proposed fix, so stop. Band `send` with no fixes: go on. A `rewrite` band never goes on: stop and say what the rewrite needs.
8. **Submit sheet.** Write `opportunities/<opp-id>/offers/<offer-id>/submit.md` (§ Submit sheet).
9. **Hand-off (STOP 4).** Report: the offer score and band, the price and its position, the cost to submit (dossier, `estimated`), and the deadline that matters (post age and T1, or the inbound reply-same-day target). Close with `**Next step:** submit on <platform> using opportunities/<opp-id>/offers/<offer-id>/submit.md, then @bidder-pipeline sent <opp-id>`.

## continue — resume at the next step

`@bidder-pipeline continue <opp-id> [- <answer>] [--follow]`

Read the tracker row (stage, Notes `stop:` marker) and the files on disk, then resume. `--follow` works here as in `run`, step 5:

| Current state | Answer given | Resumes at |
|---------------|--------------|------------|
| `captured`, open capture gaps | capture values / `unknown` | write them into `brief.md` § Capture signals (values marked `operator-reported`), then run step 3 |
| `captured`, no `fit.md`, no open stop (e.g. filed by `triage` or `@bidder-intake ingest`) | — | step 2: the capture-gap check runs, and STOP 1 is skipped if there's nothing to ask |
| `captured`, `fit.md` present | `bid` / `bridge-bid` / `pass [- reason]` | `@bidder-match decide <opp-id> - <answer>`; `pass` ends the run; otherwise step 6 |
| `captured`, `fit.md` present | none | repeat STOP 2 (no re-score unless the brief changed after `fit.md`) |
| `qualified` | — | step 6 |
| `drafted`, `stop: review-fixes` | `approve` / `approve F<n> …` / edits | apply exactly the approved rows of `review-fixes.md` (edits replace the proposed text), mark each row `applied <date>` or `declined`, re-run the coherence audit and offer score, then step 8. `review-fixes.md` missing → re-run step 7 and stop again; never guess what `approve` meant |
| `drafted`, no `submit.md` | — | step 7 |
| `drafted`, `submit.md` present | — | repeat STOP 4 |
| `submitted` and later | — | not a pipeline step: point to `today` or the matching offer mode (`followup`, `revise`, `interview`) |
| `passed` | — | stop: `passed <date> — <reason>`. Re-opening needs `@bidder-match decide <opp-id> - bid` (operator override) |

An answer that doesn't fit the open stop point (for example `bid` while capture gaps are open) → don't guess. Ask **one** question naming the open stop.

## triage — several posts at once

`@bidder-pipeline triage - <posts | text file | export> [--top <n>]`

1. **Split** the payload into posts: lines holding only `---`, `Opportunity:` lines (concept §2 reading rules), export rows, or clearly separate posts in a screenshot. Run `@bidder-intake ingest` for each, so every post gets a brief and a `captured` row. Report duplicates of already-tracked posts (same platform, same client words) instead of filing them twice.
2. **Quick screen** each post per concept §4: vetoes (only when `profiles-ready` is PASS; otherwise say `vetoes not checked — no certified profile`) and `+`/`0`/`−` signals from the capture card. **Never** call it a score, and never write `fit.md`.
3. **Rank** per concept §4 and pick the top N (default 3). Vetoed posts get no rank number: their Rank cell is `skip — <veto>`, and they're listed after the ranked rows.
4. **Write** `.work.bidder/reports/YYYYMMDD-triage.md` (a dated report of record; a second triage the same day writes `YYYYMMDD-triage-2.md`):

```markdown
# Triage — <YYYY-MM-DD> — <n> posts
Status: Draft (<date>)
Needs: pick which to run (default: the top <N>)

| Rank | Opp id | Platform | Motion | Veto | Signals (+/0/−) | Why | Command |
|------|--------|----------|--------|------|-----------------|-----|---------|
| 1 | … | … | inbound | — | motion + · fresh + · bids + · client 0 · overlap + | invite; 3 bids; NAV sync is a core capability | `@bidder-pipeline continue <opp-id>` |
| skip — below floor | … | … | bid | below floor net of 20% fee | — | budget $150 vs floor $400 | `@bidder-match decide <opp-id> - pass` (if you agree) |

## Not checked
<signals the posts didn't show — the capture-card fields to copy next time>

## Next action
`@bidder-pipeline continue <rank-1 opp-id>`
```

5. Report the top N in ≤N+2 lines. Close with `**Next step:** @bidder-pipeline continue <rank-1 opp-id>`.

Client names and handles never appear in the triage report. Use opp-ids and signals only.

## today — what to do now

`@bidder-pipeline today` (read-only; writes nothing)

1. Read the tracker (with mode `database`, after `sync`; leave out ids that `list_opportunities` marks `archived`, and add those marked `folder_missing`). An AI result waiting for a decision is a note on its opportunity's row. For each open row, read only what the queue order needs: `Response`, stage, motion, and the Notes dates.
2. Build the queue in the order of concept §5, oldest first within each rank. Follow-up eligibility: a platform or channel that the dossier **or playbook T13** says doesn't let the freelancer message first gets **no** follow-up row, only a one-line note with the reason. This includes Upwork open posts (T13, `estimated`). Where neither source says, the row reads `follow-up due — check the platform lets you message first (dossier silent)`. Don't assume either way.
3. Add the **sourcing** row per `live` platform profile: link its `operating-guide.md` § Finding work, and if a profile has no guide, `@bidder-presence write <platform> <profile-id>`.
4. Output ≤12 rows: `# · item · opp-id · age · command`. Then one line of counts (`captured n · qualified n · drafted n · submitted n`). Close with exactly one `**Next step:**`, the rank-1 command. If the queue is empty, the next step is the top sourcing row.
5. If `profiles-ready` is not PASS, say so in the first line and make the unblocking command the next step. Capture-only work stays listed.

## sent — record the operator's submission

`@bidder-pipeline sent <opp-id> [- <YYYY-MM-DD>] [- <note>]`

1. Require stage `drafted`. Anything else → stop with the current stage and the right command. Resolve which offer was sent; the operator's statement also selects it, unless another offer is `selected` → ask.
2. This records the operator's own statement that they submitted on the platform. It is not an action on the platform. Set that offer's status to `sent`, write stage `submitted`, `Response` `none`, and append `submitted <date>` to the Notes (date given, else today).
3. Report the follow-up rule for this platform from the dossier and T13: the earliest follow-up date (submitted + 2 days) and the latest (+4 days), or `no follow-up — <platform> doesn't let you message first` (dossier or T13, `estimated`), or `follow-up window <dates> — check the platform lets you message first (dossier silent)`.
4. Close: `**Next step:** @bidder-pipeline today`.

## status

Read-only: per open opportunity, the stage, the open stop point (if any) and the resume command. No writes.

---

## Submit sheet

`opportunities/<opp-id>/offers/<offer-id>/submit.md`, produced by `run` step 8 (and by `continue` when it reaches step 8). It contains only package content, rearranged in the order the platform's form asks for it, so the operator pastes it top to bottom. It never adds new claims.

```markdown
# Submit sheet: <opp-id>
Status: In review (<date>) — offer score <final>/100 (<band>)
Needs: you submit on <platform>; nothing is sent by Bidder OS

## Before you submit
- [ ] The post is still open and unchanged since capture (<captured date>)
- [ ] Platform profile live for <profile-id> on <platform> (or: warning from fit.md)
- [ ] Cost to submit: <connects / bids / none> (`estimated` — dossier § Costs & fees)
- [ ] Fee shown on the platform matches the one in pricing.md (<n>%); if not, re-run `@bidder-offer revise <opp-id> - fee is <n>%`

## Fields, in the platform's order
| # | Platform field | Paste from |
|---|----------------|-----------|
| 1 | <e.g. Upwork: bid type + amount / milestones> | `offers/<offer-id>/pricing.md:L<n>` |
| 2 | <cover letter> | `offers/<offer-id>/cover-letter.md` (whole file body) |
| 3 | <screening question 1, verbatim> | `offers/<offer-id>/screening-answers.md:L<n>` |
| … | | |

## After you submit
`@bidder-pipeline sent <opp-id>` — records the date and tells you when a follow-up is due.

## Next action
Submit on <platform>, then run `@bidder-pipeline sent <opp-id>`.
```

The field order comes from the dossier's § Bidding & proposal grammar and the motion table in `skills/bidder-offer/skill.md` § write. Examples:
- **Upwork:** bid fields → cover letter → screening answers → attachments or work sample.
- **Freelancer:** amount → delivery time → cover letter → milestones.
- **Fiverr:** custom-offer fields (description, price, delivery days, revisions, extras).
- **Malt:** first reply, then the quote fields (title, deliverables, days, rate or fixed price, start date).

A field the dossier doesn't name is listed as `check on the platform` rather than invented.

---

## Hard rules

- Never submit, post, message, or log in anywhere. Stop 4 is always the operator's.
- Never answer a stop point for the operator. `--follow` applies to a `bid` with a score ≥70 and no veto, and to nothing else (not bridge-bid, not pass, not review fixes).
- Never write `fit.md`, `offers/<offer-id>/` or a stage another skill owns. Never write a quick-screen value as a score.
- Never skip a sub-skill's audit, gate or scoring step to go faster.
- Capture values the operator reports are marked `operator-reported`. Values the post didn't show stay `unknown`, never guessed.
- Client PII stays in the opportunity directory; reports and queues use opp-ids.

## Anti-patterns

- Asking for every capture-card field "to be thorough". Ask only what changes the score or the floor test.
- Running five posts through full scoring when triage would have shown that three are vetoed.
- Treating `today` as a report to read rather than a queue with one next command.
- A submit sheet that rewrites the offer instead of pointing to its lines.
- Re-scoring on every `continue` when nothing in the brief changed.
