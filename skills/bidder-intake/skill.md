---
name: bidder-intake
description: >-
  Capture a potential opportunity in any format — pasted or organized
  (labelled) text, text files, images,
  screenshots, PDFs, job-board exports, URLs — into a structured
  opportunity brief. Modes: ingest (capture + extract + file), list
  (tracker summary), status (read-only). Ungated: capture must never be
  blocked by profile state. Extracts structured fields (client, budget,
  timeline, deliverables, stack, screening questions); never prices,
  bids, or judges fit — that is bidder-match.
---

# bidder-intake

**Purpose:** Turn "I saw this job" into a filed, structured brief so nothing is lost and match/offer can work from facts, not screenshots-in-context.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (brief.md opens with a Status/Needs header).

---

## I0 — Load and accepted inputs

**Step 0 — load the data. Do this first, before opening any opportunity file.** If the project root has `bin/bidder-data`, the opportunity may also live in an app's database, and the files alone can be out of date or incomplete:

```bash
bin/bidder-data check
bin/bidder-data sync               # when check says "Mode: database"
bin/bidder-data list
```

Look for the same job in the list and in the files (same link, or the same client words): report a duplicate instead of filing it twice. Rules for every mode and problem: `concepts/opportunity-store/README.md`. No `bin/bidder-data` → work on the files. An app that runs this skill itself has already loaded everything and skips this step. Otherwise every report starts with `Data: database` or `Data: files` (or `stopped` / `unknown` with the reason).

| Input | Handling |
|-------|----------|
| Pasted text (job post, DM, email) | store verbatim in `source/` |
| Image / screenshot | store; extract text from any visible post content |
| PDF / document | store; extract text |
| Organized text: labelled lines, headings or a table — pasted, or a `.txt`/`.md` file path (`concepts/opportunity-flow/README.md` §2, the input card) — also for calls, referrals, DMs without a post | store verbatim (a file: copy it, leave the original alone); map each label to its field by the §2 reading rules; `unknown` stays `unknown` |
| Job-board export (text or CSV) | store; treat each row as one opportunity |
| Several posts in one paste or file (separated by a line holding only `---`, each opened by an `Opportunity:` line, or clearly separate posts in one screenshot) | split; one brief + one tracker row per post; each `source/` holds only its own post. `@bidder-pipeline triage` ranks them afterwards |
| URL | store the URL + any fetchable text; note if fetch was unavailable |

If the input contains no opportunity (e.g. a resume), stop: report what was received and ask whether it was meant for `@bidder-profile`.

---

## ingest

1. **Assign id:** `<platform>-<YYYYMMDD>-<slug>` (e.g. `upwork-20261220-erp-sync`). Platform guessed from content, normalized to a canonical slug (`upwork | freelancer | fiverr | malt | peopleperhour | workana | guru | contra | truelancer | twine | generic` — registry: `concepts/platform-adaptation/README.md`); `generic` when unknown. Collision → suffix `-2`, `-3`.
2. **File it:** `opportunities/<opp-id>/source/` (raw material) + `brief.md`.
3. **Extract** (leave `unknown` rather than guess):
   - Title or operator reference, and link, if given.
   - Client: name/handle, country, spend, rating, hire history (if shown).
   - Problem **in the client's words** (quote, don't paraphrase away nuance).
   - Deliverables / scope signals.
   - Tech stack or domain terms.
   - Budget or bid range, payment type (fixed/hourly), timeline.
   - Screening questions (verbatim) and required answers.
   - Platform norms implied: proposal fields, interview stage, connects cost.
   - **Motion and channel** (registry § Sales motions): `bid` (public post), `inbound` (invite, message, Fiverr brief, Malt project request), or `listing` (a buyer wants changes to a published package). Record the channel in the platform's own words (e.g. `invite`, `brief`, `custom-offer request`, `quote request`).
   - Language of the post (critical on Workana and Malt).
   - **Capture signals** — the platform's capture card (`concepts/opportunity-flow/README.md` §3): proposals/bids count, post age, payment verified, client spend/history, connects or bids required, fee shown, invite vs open post — whatever the payload shows. Write them under `## Capture signals` in brief.md; values not shown are `unknown` (never guessed), values the operator states are marked `operator-reported`.
   - **Other details:** labelled values that fit no field above, under `## Other details`; scores, fit opinions or suggested prices in the source are marked `source note` and never used as ours.
   - **Captured:** date and time of ingest, and the post age if shown (speed, playbook T1).
4. **Write brief.md** per the clarity contract: Status `Draft`, Needs = missing fields the operator should fill (or `none`).
5. **Record:** write `opportunities/<opp-id>/opportunity.md` (`concepts/opportunity-records/README.md` §2) with stage `captured`, every label present (`unknown` or `none` when empty) and `captured <YYYY-MM-DD>` in the notes block. Then add its summary row to `opportunities/tracker.md`.
6. **Save:** in `Mode: database`, `bin/bidder-data sync <opp-id>` puts the new opportunity in the app. Report an open problem word for word.
7. **Gaps:** each missing critical field → one UNKNOWNS.md entry **or** one `**Needs your answer:**` item; never both.

Critical fields (missing one blocks a good match): deliverables, budget signal, timeline, platform, motion. Missing capture-card signals are not critical: they cost the fit score partial credit, and `@bidder-pipeline run` asks only for the ones that move the score.

A plain Fiverr gig order or PeoplePerHour Hourlie bought as listed is **not** an opportunity to bid on — the work is already sold. Don't file it; tell the operator to deliver it. File it only when the buyer asks for a change in scope or price.

## list

Read-only: tracker table — opp-id · platform · stage · budget signal · next action per row.

## status

Read-only counts per stage: captured / qualified / drafted / submitted / won / lost / passed, plus oldest untouched `captured` row (the leak risk).

---

## Hard rules

- **Never price or bid** here — no numbers beyond what the client stated.
- **Never judge fit** here — that is `bidder-match score`.
- Raw source is immutable: never edit files in `source/`.
- Client PII stays in the opp directory; never in HANDOFF, offers, or reports.
- If `opportunities/tracker.md` is missing → redirect: `To proceed: @bidder-bootstrap init`.

## Anti-patterns

- Summarizing away the client's exact words (quote the problem).
- Filling budget/timeline with guesses.
- Dropping a labelled value because no field matches it (it goes under `## Other details`).
- Dropping screenshots without storing them in `source/`.
- Creating briefs without a record and tracker row (the opportunity becomes invisible).
