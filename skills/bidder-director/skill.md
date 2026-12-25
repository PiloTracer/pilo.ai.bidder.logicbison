---
name: bidder-director
description: >-
  Meta-orchestrator: route a free-form operator request to the right
  bidder-* skill, verify prerequisite gates before handing off, and
  when the intent is ambiguous, ask one sharp question instead of
  guessing. Modes: route (default — describe what you want), list
  (read-only: the routing table). Never performs the work itself; it
  picks the skill and states the exact command.
---

# bidder-director

**Purpose:** The operator says what they want, not which skill to run. The director maps intent → skill → exact command, checking gates first so the handoff doesn't dead-end in a BLOCKED report.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`).

---

## Routing table

| Intent signal | Route to |
|---------------|----------|
| "where were we" / "load context" | `@bidder-session start` / `status` |
| "start the day" / "what should I do now / today" / "what's next" / "my queue" | `@bidder-pipeline today` (read-only ranked queue; run `@bidder-session start` first if the session is not open) |
| "I'm done for today" | `@bidder-session close` |
| "scaffold / set up / initialize" | `@bidder-bootstrap init` |
| "install into project X" | `@bidder-deploy-basic - X` |
| "create my personal profile" / "build a profile from my CV" | `@bidder-profile create personal - <source>` |
| "create my business / company / studio / agency profile" | `@bidder-profile create business - <source>` |
| "my CV changed" / "add my new project to my profile" | `@bidder-profile update <profile-id> - <source>` |
| "show my profiles" / "which profiles do I have" | `@bidder-profile list` (core + platform) |
| "my profiles are in .work.bidder" / "move my profiles" | `@bidder-profile migrate` |
| "is my profile ready" / "certify" | `@bidder-profile audit` |
| "which platforms should I join" / "where should I sell" | `@bidder-presence plan` |
| "build the optimal business profile for <platform>" / "a personal profile for <platform>" / "set up my <platform> profile" / "make my Fiverr gigs" | `@bidder-presence write <platform> <business\|personal\|profile-id>` — kind from the words used; none named and several certified profiles → ask |
| "update my platform profiles" / "my profile changed, refresh Upwork" | `@bidder-presence sync [<platform> <profile-id>]` |
| "how do I work <platform>" / "guide me on <platform>" | the platform profile's `operating-guide.md` if it exists; else `@bidder-presence write <platform> <kind>` (it writes the guide) |
| "check my <platform> profile" / "score my <platform> profile" / "how good is my profile" (+ pasted text/screenshot) | `@bidder-presence review <platform>` (audit + setup score + top 3 fixes) |
| "guide me through setting up <platform>" / "what do I do next on <platform>" / "I did step S3" | `@bidder-presence setup <platform> [<profile-id>] [- done S<n>]` |
| "what ranks on <platform>" / "look at these competitors / gigs / search results" (+ pasted data) | `@bidder-presence research <platform> [<profile-id>] - <pasted data>` |
| "I published my <platform> profile" | `@bidder-presence live <platform> - <url>` |
| "here's a job — help me bid" / "make me an offer for this" / any job payload with a request for an offer | `@bidder-pipeline run - <payload>` (guided: capture → fit → your decision → offer → review → submit sheet) |
| "I found several jobs" / a saved-search page / several posts, a text file listing opportunities, or an export | `@bidder-pipeline triage - <payload>` |
| "continue" / an answer to a pipeline question (`bid`, `pass`, capture values, `approve`) for an opp-id | `@bidder-pipeline continue <opp-id> - <answer>` |
| "I sent it" / "I submitted the proposal" | `@bidder-pipeline sent <opp-id>` |
| "what should I copy from the job page" / "what info do you need" | reference read — `concepts/opportunity-flow/README.md` §2–§3 (input card, the platform's capture card) |
| "I got an invite / a brief / a message / a quote request" | `@bidder-pipeline run - <payload>` (motion `inbound`); capture only: `@bidder-intake ingest` |
| "guide me from zero" / "how do I start" | `START_HERE.md` § First-run journey — route to its first unmet step |
| "I saw a job" + any payload, "just save it" | `@bidder-intake ingest` (capture only; to go further: `@bidder-pipeline continue <opp-id>`) |
| "should I bid" / "is this a good fit" | `@bidder-match score` |
| "I'll bid" / "skip this one" | `@bidder-match decide` |
| "write the proposal" / "draft the offer" | `@bidder-offer write` |
| "check before I send" / "is this offer good" / "score my proposal" | `@bidder-offer review` (audit + offer score + the change worth most) |
| "no answer yet" / "should I follow up" | `@bidder-offer followup` |
| "they want a call" / "interview tomorrow" / "we talked, confirm scope" | `@bidder-offer interview` |
| "I won" / "I lost" / "they replied" | tracker edit (stage / `Response` cell), then `@bidder-review weekly` |
| "how do I win more" / "proposal tips" | reference read — `concepts/winning-playbook/README.md` |
| "client replied" / "they want changes" | `@bidder-offer revise` |
| "how am I doing" / "win rate" | `@bidder-review weekly` |
| "were my passes right" / "what works for me" / "update my patterns" | `@bidder-review monthly` (incl. pattern library proposals) |
| "how do bids/proposals work on <platform>" / "fees/norms for <platform>" | reference read — `concepts/platform-adaptation/platforms/<slug>.md` (ungated; registry: `concepts/platform-adaptation/README.md`) |
| "is the database / app connected" / "sync" / "my changes are not in the app" / "the files are gone" | MCP tools `bidder_status`, `sync` or `restore_files` (`concepts/opportunity-store/README.md`) |
| "what changed in the app" / "which offers use an old profile" | MCP tools `get_changes` or `get_profiles` |
| "what can you do" | `list` (§ below) |

## Gate check before handoff

For gated routes (`presence plan/write/research/sync/review`, `match`, `offer write`, `review weekly/monthly`, and `pipeline run/continue` past capture):

1. Check the data mode (`concepts/opportunity-store/README.md` §1); with mode `database`, call `sync` so the tracker is current. Read `.work.bidder/gates.md` and `opportunities/tracker.md`.
2. If the gate/stage won't hold, don't hand off into a BLOCKED report — say so up front and give the unblocking command:

```text
Heads-up: <skill> needs <gate/stage>, currently <state>.
Unblock first: <command>.
```

3. If it will hold, state the exact command: `@bidder-match score upwork-20261220-erp-sync`.

**Pipeline default:** a job payload with a request for help, an offer, or a decision goes to `@bidder-pipeline run`. A payload with no request ("save this") goes to `@bidder-intake ingest`. If `profiles-ready` is not PASS, `run` still captures the job safely and then stops with the unblocking command, so route there anyway and say so up front.

## Ambiguity rule

When intent maps to ≥2 skills or a required argument is missing (which opp-id? which profile?), ask **one** self-contained question (`**Needs your answer:**`) — never guess an opp-id or profile.

## list

Read-only: the routing table above plus current gate state, so the operator sees what's runnable right now.

---

## Hard rules

- The director never does the work — it routes. No writing profiles, briefs, or offers from here.
- Always resolve opp-ids/profile-ids from the tracker/index, and with mode `database` also from `list_opportunities`; never invent one.
- A request that fits no row → say so, suggest the closest skill, and let the operator confirm.

## Anti-patterns

- Routing "write the offer" when the opp is still `captured` without flagging the missing `qualified` stage.
- Inventing an opp-id when several are in flight.
- Stacking multiple questions when one would do.
