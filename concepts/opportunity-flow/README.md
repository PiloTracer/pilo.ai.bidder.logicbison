# Opportunity flow — from "I found a job" to a send-ready offer

How the operator brings work in and how Bidder OS gets them to a strong offer quickly. Used by `@bidder-pipeline` (orchestrator), `@bidder-intake`, `@bidder-director`. The rubric (`concepts/opportunity-fit/README.md`), the offer standard (`standards/20261220-OFFER-STANDARD.md`) and the playbook (`concepts/winning-playbook/README.md`) stay binding. This page only says **in what order**, **what to give**, and **where the operator decides**.

## 1. The flow and its stop points

```text
operator pastes a job ─► capture ─► [STOP 1 capture gaps] ─► fit score ─► [STOP 2 bid / bridge / pass]
        (any format)    @bidder-intake                      @bidder-match           @bidder-match decide
                                                                                         │
   [STOP 4 operator submits] ◄─ submit sheet ◄─ [STOP 3 review fixes] ◄─ review ◄─ offer write
        @bidder-pipeline sent      submit.md                                @bidder-offer
```

One command drives the whole line: `@bidder-pipeline run - <job>`. It halts at a stop point and resumes with `@bidder-pipeline continue <opp-id> - <answer>`.

| Stop | Why it is the operator's | What the operator gives |
|------|--------------------------|-------------------------|
| 1 Capture gaps | Only the operator can see the job page signals the post text lacks | The missing capture-card values, or `unknown` |
| 2 Decide | The rubric advises; the operator decides (`skills/bidder-match/skill.md` § decide) | `bid`, `bridge-bid` or `pass` (+ reason). `--follow` pre-authorizes `bid` only when the score is ≥70 with no veto |
| 3 Review fixes | Changes to lead-facing text need approval (`skills/bidder-offer/skill.md` § review) | `approve` / edits |
| 4 Submit | Bidder OS never posts or sends (`.cursorrules` § Contact a client) | Submits on the platform, then `@bidder-pipeline sent <opp-id>` |

A stop with nothing to ask is skipped. With every capture field present, stop 1 never shows.

## 2. What the operator can give

Anything `@bidder-intake` accepts: pasted post text, **organized text** (labelled lines, below), a text file's path, a screenshot, a PDF, a job-board export, a URL, a client message. **Several posts at once** work too: separate them with a line holding only `---`, start each with its own `Opportunity:` line, or paste an export. Each post becomes its own brief (`@bidder-pipeline triage`).

**Organized text — the input card.** Use it for a job you have already written up, or when there is no post (a call, a referral, a DM summary). Every line is optional, and an unknown line stays `unknown`:

```text
Opportunity:         <title or your own reference — starts a new opportunity>
Link:                <job page URL>
Platform:            (upwork | fiverr | … | generic)
Motion:              (bid = public post | inbound = invite / message / brief / quote request | listing = buyer asks to change a gig)
Client:              <name or handle, country, history if shown>
Client's words:      "<the problem or full post text, exactly as they said it>"
Deliverables:        <what they want delivered>
Stack / skills:      <tools, technologies, domain terms>
Budget / type:       <stated range, fixed or hourly — or unknown>
Timeline:            <deadline or duration>
Screening questions: <verbatim, one per line>
Signals seen:        <the capture-card values for this platform — §3>
My availability:     <start date / hours a week, if it matters for this one>
```

How labelled text is read:

- **Labels are matched by meaning, not exact spelling.** Markdown headings, bold labels, bullets, tables and other languages work the same way (`Budget`, `## Budget`, `Presupuesto`). Order doesn't matter. A value runs until the next label, so it can span several lines or paragraphs.
- **One opportunity per `Opportunity:` line or `---`.** Both together still mark one boundary. A `---` or heading inside one opportunity (its fields continue, no new title, link or client) is not a boundary. If the split is unclear, ask one question before filing.
- **A label with no matching field** is kept in the brief under `## Other details`, never dropped.
- **Only quoted or post text counts as the client's words.** A summary is recorded as a summary, and the verbatim problem stays `unknown`.
- **Scores, fit opinions or suggested prices in the text** are kept as `source note`. They never replace `@bidder-match` scoring or `@bidder-offer` pricing.
- **Conflicting values** (label says $500, post text says $800): record both and ask.

Worked example: `examples/opportunities/opp-EXAMPLE-organized-text.md`.

## 3. Capture cards — what to copy besides the post text

The post text rarely carries the signals behind **Competition (15%)** and **Client quality (10%)**. Without them, a quarter of the fit score runs on partial credit. Each card lists what the platform shows and the reason to copy it. The values are the operator's observation at capture time. Platform facts come from the dossier (`concepts/platform-adaptation/platforms/<slug>.md`), so verify volatile ones there.

| Platform | Copy these (in addition to the post) | Feeds |
|----------|--------------------------------------|-------|
| Upwork | proposals count band · post age · payment verified · client total spent + hire rate · connects required · the **fee shown** on the proposal screen · invite or open post | competition · client quality · floor test (fee) · T1/T2 |
| Freelancer | bids count + **average bid** · post age · payment verified · client rating + awarded history · project or contest · fee shown / bid balance required if shown | competition · price position band · client quality · floor test |
| Fiverr | channel (message / Brief / custom-offer request / change to an order) · buyer's order history if shown · fixed or hourly (seller eligibility / hours) · whether a "free sample" is asked | motion · price fit · client quality · red flag |
| Malt | request type (project request / message) · company named · start date + duration · remote/on-site and country eligibility · whether several freelancers were contacted (if stated) | client quality · timeline/eligibility fit · speed |
| Workana | proposals count · post age · post language · payment verified · award history | competition · language rule · client quality |
| PeoplePerHour | rail (Project or Hourlie change) · proposals count if shown · payment verified · buy history · **lifetime billing with this client** (the fee tier) · funded deposit if shown | competition · client quality · floor test |
| Guru | payment verified · employer history · invite or open job · bids left this month · proposed SafePay balance / payment term | client quality · bid budget · payment risk |
| Contra | company identified · opportunity or inbound message · rate range · applicants or shortlist if shown · escrow/project type if known | client quality · motion · competition · budget fit |
| Truelancer | payment verified · budget anchor · proposals count · proposals left this month | veto (stricter gating) · competition |
| Twine | applications count or cap if shown · post age · brief specificity · applications left | competition · speed |
| Direct / generic | how they found you · decision maker named · budget stated or not | client quality · motion |

**Ask only what moves the score.** The run asks for a missing value only when it changes a rubric factor or the floor test. Example: the Upwork fee matters to the floor test; a Contra rate range can inform budget fit but it is not a fee. One numbered list, at most once per opportunity.

## 4. Triage — many posts, five minutes

For a batch from a saved search or alert (`@bidder-pipeline triage - <posts>`):

1. **Capture each post** as its own brief with stage `captured`, so nothing is lost.
2. **Quick screen** each one. This is not the fit score; it only sorts the posts.
   - **Veto** (needs `profiles-ready`): below the floor net of fee when a budget is stated, a declined domain, the concurrency cap. A vetoed post gets the label `skip — <veto>`.
   - **Signals**, each `+`, `0` or `−`, from the capture card:
     - motion: inbound `+`
     - freshness: fresh `+`, stale `−`. Stale means older than the dossier's staleness hint, e.g. Upwork about 3 days with 50+ proposals (`estimated`).
     - competition: few bids `+`
     - client quality: payment verified with history `+`, unverified `−`
     - profile overlap: the deliverables name capabilities in a certified profile `+`
3. **Rank** the posts without a veto by motion (inbound first, T2), then the number of `+` minus `−`, then freshness. Vetoed posts get no rank: they're listed after, labelled `skip — <veto>`.
4. **Recommend** the top N to run now (default 3: deep work beats volume, T4) with `@bidder-pipeline continue <opp-id>`. Give the others a one-line skip reason. The queue goes to `.work.bidder/reports/YYYYMMDD-triage.md`.

A skipped post stays `captured`; triage never writes `passed`. Pass reasons are what `@bidder-review monthly` audits, so they come only from `@bidder-match decide`. The operator can bulk-pass with `@bidder-match decide <opp-id> - pass` per row.

## 5. The today queue

`@bidder-pipeline today` ranks every open item. The order follows the playbook. A reply or an inbound request loses the most value per hour of delay (T14, T2). Sourcing new posts comes last, after everything already in motion.

| # | Item | Found by | Command |
|---|------|----------|---------|
| 1 | Client replied, awaiting your answer | tracker `Response` = `replied` and stage `submitted` | `@bidder-offer revise <opp-id> - <their message>` |
| 2 | Call or interview scheduled | `Response` = `interview` | `@bidder-offer interview <opp-id>` |
| 3 | Invite / inbound request not yet answered | motion `inbound`, stage `captured`/`qualified` | `@bidder-pipeline continue <opp-id>` |
| 4 | Qualified, offer not written | stage `qualified` | `@bidder-pipeline continue <opp-id>` |
| 5 | Drafted, not submitted | stage `drafted` | open `submit.md`, then `@bidder-pipeline sent <opp-id>` |
| 6 | Follow-up due | `submitted`, no response, 2–4 days since `submitted <date>`, no `followup` note, and the platform allows it (dossier or T13; e.g. not Upwork open posts). Silent sources → the row says to check | `@bidder-offer followup <opp-id>` |
| 7 | Captured, not scored | stage `captured`, motion `bid` | `@bidder-pipeline continue <opp-id>` |
| 8 | Stale | `captured` older than 3 days on a `bid` platform, or `drafted` older than 2 days | pass it or refresh it |
| 9 | Source new work | each `live` platform profile | its `operating-guide.md` § Finding work (saved searches, alerts), then `@bidder-pipeline triage - <posts>` |

## 6. Speed targets (`assumption` until the tracker proves them)

| Target | Default | Why |
|--------|---------|-----|
| Reply to a client message or inbound request | same working day | T14; Malt and Fiverr clients often contact several sellers at once (dossiers) |
| Capture → submit on a `bid` post | within 24 h of capture, earlier on fresh posts | T1 |
| Follow-up | once, after 2–4 days, where allowed | T13 |

The record notes (and the tracker's Notes column) carry `captured <date>`, `submitted <date>` and `followup <date>`, so `@bidder-review weekly` can report time-to-submit per platform and test these defaults against the operator's own reply rates.

## 7. Never

- Never auto-submit, auto-message, or auto-pass. Every client-facing or record-of-decision step belongs to the operator.
- Never show a quick-screen result as a fit score, and never skip `@bidder-match score` for an opportunity that gets an offer.
- Never ask for a capture value that changes nothing.

## Next action

None: reference concept. Changes go through a dated `@bidder-review monthly` report or an owner decision.
