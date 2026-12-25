# Opportunity records — labelled text shared by skills and apps

How an opportunity and its offers are stored so that skills, the operator and a companion app can all read and change them without losing each other's work. Binding for `@bidder-intake`, `@bidder-match`, `@bidder-offer`, `@bidder-pipeline` and `@bidder-review`. The labels extend the input card in `concepts/opportunity-flow/README.md` §2.

## 1. Files

```text
.work.bidder/opportunities/
├── tracker.md                  summary table, one row per opportunity
└── <opp-id>/
    ├── opportunity.md          the record: stage, response, profile, notes
    ├── brief.md · fit.md       as produced by intake and match
    ├── source/                 raw material, never edited
    └── offers/<offer-id>/      one folder per offer
        ├── offer.md            the record: status, profile, price
        ├── cover-letter.md · screening-answers.md · deliverables.md
        ├── pricing.md · questions.md · claims-map.md
        └── review-fixes.md · submit.md · followup.md · call-prep.md · scope-confirmation.md   (when produced)
```

`{OFFER}` in any skill means `opportunities/<opp-id>/offers/<offer-id>/`. Offer ids are `offer-1`, `offer-2`, … in order of creation and are never reused.

## 2. The opportunity record

```markdown
<!-- bidder:record opportunity v1 -->
<!-- GUIDE: Shared with other tools. Change only the text after a label. Keep every label,
     even when its value is "unknown" or "none". Set "Updated by" to who made the change.
     Rules: concepts/opportunity-records/README.md -->
# Opportunity record

- **ID:** upwork-20261221-erp-sync
- **Opportunity:** ERP to webshop sync
- **Workspace:** none
- **Platform:** upwork
- **Motion:** bid
- **Link:** https://example.com/jobs/erp-sync
- **Client:** unknown
- **Budget / type:** $4,000 fixed
- **Timeline:** 6 weeks
- **Stage:** captured
- **Board:** candidate
- **Response:** none
- **Profile:** none
- **Bid mode:** none
- **Score:** none
- **Outcome reason:** none
- **Next step:** `@bidder-match score upwork-20261221-erp-sync`
- **Updated by:** operator

<!-- bidder:begin notes -->
captured 2026-12-21
<!-- bidder:end notes -->
```

| Label | Allowed values | Set by |
|-------|----------------|------------|
| Stage | `captured`, `qualified`, `drafted`, `submitted`, `won`, `lost`, `passed` | the promoting skill (`skills/SKILL_DEPENDENCIES.md`), the operator, or an app acting for the operator |
| Board | `candidate`, `evaluating`, `qualified`, `preparing-offer`, `submitted`, `in-conversation`, `won`, `lost`, `passed` | an app; skills set it only as in §4 |
| Response | `none`, `viewed`, `replied`, `interview` | operator |
| Profile | a core profile id, or `none` | `@bidder-match decide` |
| Bid mode | `literal`, `bridge`, `none` | `@bidder-match decide` |
| Workspace | an app's workspace id, or `none` | app; skills copy it unchanged |

The notes block holds the tracker Notes: `captured <date>`, `submitted <date>`, `followup <date>`, `stop: <name> <date>`, outcome and override notes. One per line.

## 3. The offer record

```markdown
<!-- bidder:record offer v1 -->
<!-- GUIDE: Shared with other tools. Change only the text after a label. Keep every label,
     even when its value is "unknown" or "none". Set "Updated by" to who made the change.
     Rules: concepts/opportunity-records/README.md -->
# Offer record

- **ID:** offer-1
- **Offer:** Fixed price, full scope
- **Status:** in-progress
- **Profile:** senior-backend
- **Bid mode:** literal
- **Price:** $6,800 fixed
- **Offer score:** none
- **Based on:** none
- **Updated by:** operator

<!-- bidder:begin notes -->
<!-- bidder:end notes -->
```

| Status | Meaning | Set by |
|--------|---------|--------|
| `in-progress` | being written | `@bidder-offer write` / `revise` |
| `in-review` | written; coherence audit passed | `@bidder-offer write` / `revise` |
| `final` | complete, ready to be chosen | operator |
| `selected` | the one offer to submit | operator |
| `sent` | submitted by the operator; its files are frozen | `@bidder-pipeline sent` |
| `discarded` | rejected, kept for reference | operator |

At most one offer per opportunity is `selected` or `sent`. After `sent`, a client's change request goes into a new offer with `Based on:` naming the sent one.

**Which offer a command means:** the id given, e.g. `@bidder-offer review <opp-id> offer-2`. Without an id: the `selected` or `sent` offer, else the only one that is not `discarded`. Still more than one → ask one question listing the ids and names. `@bidder-offer write <opp-id> new - <name>` starts another scenario.

## 4. Writing rules

When the project has a database, load and save around these rules as in `concepts/opportunity-store/README.md`: offers through the Bidder MCP, other records as files.

1. **The record is the source of truth.** Read the stage from `opportunity.md`. After changing it, refresh that opportunity's row in `tracker.md` in the same step. When the two disagree, the record wins and the difference is reported.
2. **Change values, not structure.** One label per line, exact spelling, value on the same line. Never remove, rename or translate a label. Keep labels you don't recognise.
3. **Long text belongs between `bidder:begin` and `bidder:end` markers** or in its own file, never in a label.
4. **Re-read just before writing.** Another tool may have changed the file since you loaded it. Keep its changes; if it changed the same value, stop and ask.
5. **Updated by** is the person's app sign-in name if known, else `operator`. Never the name of a model or tool.
6. **Board follows Stage.** When a skill changes Stage, set Board: `captured` → `candidate`, or `evaluating` once `fit.md` exists; `qualified` → `qualified`; `drafted` → `preparing-offer`; `submitted` → `submitted`, or `in-conversation` when Response is `replied` or `interview`; closed stages → the same word. A Board value that contradicts Stage is ignored and corrected.
7. **Damaged record** (missing label, unknown value, unpaired marker): report `path:L<n>` and ask. Never guess the value.

## 5. Older layouts

- **Tracker row without `opportunity.md`:** create the record from the row and `brief.md` the first time a skill works on it.
- **A single `offer/` folder:** treat it as `offer-1`. Moving it to `offers/offer-1/` needs the operator's approval.

## Next action

None: reference concept. Format changes need an owner decision and a new version number in the first line of each record.
