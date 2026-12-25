# START HERE — Bidder OS

> This file is the operator's map. Read it once; after that, the decision tree is enough.

**Maintaining the Bidder OS framework?** Run `@session-control start` for engineering work or `@ai-director - <task>` to route it. Agent OS resolves from the source pointer in `.cursorrules`; the local `.work/` stores engineering context. The workflows below are for Bidder OS domain work.

**Three rules that save you grief:**

1. **Profiles are evidence.** A profile claim without a linked evidence path is a liability, not an asset. `@bidder-profile audit` enforces this.
2. **Skills do the orchestration. Standards bind the decisions.** You almost never need to read everything at once — pick what your task needs.
3. **Your project vs the source repo:** your profiles live in your project's `profiles/` (core personal/business profiles, and `profiles/platforms/` for each platform); pipeline memory (opportunities, HANDOFF, gates) lives in `.work.bidder/`; skills, standards, concepts and scripts stay in the Bidder OS source.

---

## 1. Decision tree

```text
┌──────────────────────────────────────────┐
│  Where am I right now?                    │
└──────────────────────────────────────────┘
       │
       ├── "Bootstrap / empty .work.bidder"      ──► `@bidder-bootstrap init`
       │                                            (or `REPO_ROOT=/path/to/project bash <bidder-os>/templates/bootstrap.sh`)
       ├── "I just opened the project / lost"     ──► §2 Resume / orient
       ├── "I want to add or refresh a profile"   ──► `@bidder-profile create <personal|business> - <source>`
       │                                            or `@bidder-profile update <profile-id>`
       ├── "Is my profile ready to bid from?"     ──► `@bidder-profile audit`
       ├── "Which platforms should I join?"       ──► `@bidder-presence plan`
       ├── "Build my business profile for Upwork" ──► `@bidder-presence write upwork business`
       ├── "Build my personal profile for Fiverr" ──► `@bidder-presence write fiverr personal`
       ├── "My core profile changed"              ──► `@bidder-presence sync`
       ├── "I published it"                       ──► `@bidder-presence live <platform> <profile-id> - <url>`
       ├── "Which profile should I bid from?"     ──► `@bidder-profile list` + `@bidder-match`
       ├── "Here's a job — get me to an offer"     ──► `@bidder-pipeline run - <job post>`
       │                                            (paste text, attach image/PDF/screenshot; guided to a submit sheet)
       ├── "I found several jobs"                  ──► `@bidder-pipeline triage - <posts separated by --->`
       ├── "What should I do now / today?"        ──► `@bidder-pipeline today`
       ├── "I sent it"                            ──► `@bidder-pipeline sent <opp-id>`
       ├── "Just save this job for later"         ──► `@bidder-intake ingest - <job post>`
       ├── "Should I bid on this?"                ──► `@bidder-match score <opp-id>`
       ├── "Write the offer"                      ──► `@bidder-offer write <opp-id>`
       ├── "Check the draft before I send"        ──► `@bidder-offer review <opp-id>`
       ├── "The client came back / negotiate"     ──► `@bidder-offer revise <opp-id> - <feedback>`
       ├── "How am I doing? / win-rate"           ──► `@bidder-review weekly`
       ├── "Were my passes right?"                ──► `@bidder-review monthly`
       ├── "Record this decision"                 ──► `.work.bidder/reports/DECISIONS.md`
       ├── "I'm closing for the day"              ──► §5 Close
       ├── "I don't know which skill to use"      ──► `@bidder-director <describe what you want>`
       └── "I want to understand the system"      ──► §6 Reading order
```

---

## 1b. First-run journey — from nothing to a submitted offer

Do these in order. Each step's command is the one to type; each skill stops and says what is missing if a step before it isn't done.

| # | Step | Command | Done when |
|---|------|---------|-----------|
| 0 | Create project memory | `@bidder-bootstrap init` | `profiles/` and `.work.bidder/` exist |
| 1 | Build your core profile(s) from real material (CV, repos, case studies, past invoices for rates) — personal, business, or both | `@bidder-profile create personal - <path>` / `@bidder-profile create business - <path>` | `profiles/<id>/PROFILE.md` drafted |
| 2 | Fill the gaps it reports (evidence, rate floor, pricing bands, voice) and certify | `@bidder-profile audit` | `profiles-ready` PASS in `gates.md` |
| 3 | Choose 2–3 platforms to start on | `@bidder-presence plan` | `plans/plan_presence.md` with your choice |
| 4 | Build each platform profile — e.g. your business profile for Upwork, your personal profile for Fiverr (copy, gigs / Hourlies / catalog projects, setup checklist, operating guide) | `@bidder-presence write <platform> <personal\|business>` | `profiles/platforms/<platform>/<id>/` |
| 5 | **You** work its `setup-checklist.md`, paste `profile-copy.md` into the platform, publish, and record it; from then on follow its `operating-guide.md` | `@bidder-presence live <platform> <id> - <url>` | `profiles/platforms/README.md` row `live` |
| 6 | Find work: saved searches (bid platforms), inbox / briefs / quote requests (inbound), gig analytics (listing) — see each dossier's § Search & discovery and your `operating-guide.md`. Paste the job **plus the signals on its platform's capture card** (`concepts/opportunity-flow/README.md` §3) | `@bidder-pipeline run - <post, invite, brief, message>` (several posts: `@bidder-pipeline triage - <posts>`) | opp `captured` |
| 7 | The run scores fit and stops for **your** call | answer: `@bidder-pipeline continue <opp-id> - <bid\|bridge-bid\|pass>` | opp `qualified` or `passed` |
| 8 | The run writes the offer in the platform's shape (proposal, custom offer, Malt quote…), scores it and reviews it | approve fixes, if any: `@bidder-pipeline continue <opp-id> - approve` | opp `drafted` + `submit.md` |
| 9 | **You** submit it, pasting `submit.md` top to bottom, then record it | `@bidder-pipeline sent <opp-id>` | tracker row `submitted` |
| 9b | No reply after 2–4 days → one follow-up (where the platform allows); client wants a call → prep sheet, then a written scope confirmation. Update the tracker `Response` cell (`viewed` / `replied` / `interview`) | `@bidder-offer followup <opp-id>` · `@bidder-offer interview <opp-id>` | stage `won` / `lost` |
| 9c | Won → deliver milestone 1 early, ask for the review at completion, add the work to your profile and portfolios (playbook T18–T21) | `@bidder-profile update <id> - <delivery>` | new evidence |
| 10 | Learn from outcomes weekly; feed lessons back into profiles and presence | `@bidder-review weekly` | dated report in `reports/` |

Every step of 6–9 also exists as its own command (`@bidder-intake ingest`, `@bidder-match score` / `decide`, `@bidder-offer write` / `review`) — §4. The pipeline runs them for you in order and never skips their gates or audits.

Platforms in the registry: Upwork, Freelancer, Fiverr, Malt, PeoplePerHour, Workana, Guru, Contra, Truelancer, Twine (`concepts/platform-adaptation/README.md`). How each one works — bid, inbound or listing — changes steps 4, 6 and 8; the dossier for each platform says how.

---

## 1c. Daily routine — win faster

Most of the advantage is speed and order: answer people already talking to you before hunting for new posts (playbook T2, T14), and submit to fresh posts early (T1).

```text
@bidder-pipeline today                     1. your ranked queue — replies, calls, invites, offers to finish, follow-ups due
   └─ run the command on row 1, repeat
open each live operating-guide.md          2. sourcing — saved searches / alerts / inbox per platform
@bidder-pipeline triage - <the posts>      3. paste the batch; it captures every post and ranks them
@bidder-pipeline continue <top opp-id>     4. guided to a send-ready offer; you decide bid/pass and you submit
@bidder-pipeline sent <opp-id>             5. after submitting — records the date, tells you when to follow up
@bidder-review weekly                      once a week — reply rates, time-to-submit, lessons
```

**What to give it.** Anything: post text, screenshots, PDFs, exports, a client message. With no post (a call, a referral), paste the input card from `concepts/opportunity-flow/README.md` §2. On bid platforms, also copy the few job-page signals on the platform's capture card (§3): proposals count, post age, payment verified, client history, the fee shown. They decide 25% of the fit score.

**Where you decide.** Four stops, always yours: missing signals (answer or say `unknown`), bid/pass, review fixes, and submission. `--follow` lets a run go straight on when the fit score is ≥70 with no veto; it never passes, bridges or submits for you.

---

## 2. Resume / orient (≤5 minutes)

| Need | Command |
|------|---------|
| **Where am I / what's next?** | `@bidder-session status` + `.work.bidder/gates.md` + `.work.bidder/context/HANDOFF.md` + `.work.bidder/plans/NEXT.md` |
| Which gates have I passed? | Read `.work.bidder/gates.md`, or run `@bidder-review status` to reconcile it |
| One-paragraph status (no writes) | `@bidder-session status` |
| Free-text request / don't know skill | `@bidder-director - <describe what you want>` |
| Is the app's database connected? | the MCP tool `bidder_status`, when the project has the Bidder MCP (`concepts/opportunity-store/README.md`) |
| What opportunities are in flight? | Read `.work.bidder/opportunities/tracker.md` |
| Which profiles exist and are certified? | `@bidder-profile list` |

---

## 3. Core profiles — personal and business (`profiles/`)

Your core profiles are the source of everything: every platform profile and every offer is built from them, and every public claim traces back to their evidence. Keep one **personal** profile (you as an individual) and/or one **business** profile (the studio or company you run).

| You need… | Run |
|-----------|-----|
| Build your personal profile from a CV, repos, PDFs, notes | `@bidder-profile create personal - <path|repo|paste>` |
| Build your business profile from company material | `@bidder-profile create business - <path|repo|paste>` |
| Fold new evidence into an existing profile | `@bidder-profile update <profile-id> - <source>` |
| See every profile — core and platform — with audit and sync state | `@bidder-profile list` |
| Certify a profile (promotes `profiles-ready`) | `@bidder-profile audit <profile-id>` |
| Check pricing posture is current | `@bidder-profile update <profile-id> - pricing` |
| Profiles still under `.work.bidder/profiles/` (older project) | `@bidder-profile migrate` |

**Binding:** only `@bidder-profile audit` promotes or demotes `profiles-ready`. Do not hand-edit a PASS without an audit run.

---

## 3b. Platform profiles (`profiles/platforms/`)

One platform profile per platform × core profile — e.g. `profiles/platforms/upwork/<business-id>/`, `profiles/platforms/fiverr/<personal-id>/`. Each folder holds `PLATFORM_PROFILE.md` (what it is, state, account type), `profile-copy.md` (paste-ready fields within the platform's limits), `listings.md` (gigs, Hourlies, catalog projects, services — where the platform sells packages), `setup-checklist.md` (numbered steps to go-live), `operating-guide.md` (how to find work, bid, deliver and grow on that platform, command by command), `claims-map.md` and `research/` (what ranks there, from data you paste). Every write and review grades the profile with a **setup score** (0–100) and names the top 3 fixes.

| You need… | Run |
|-----------|-----|
| Which platforms fit each profile, and in which order | `@bidder-presence plan` |
| The optimal business profile for a platform | `@bidder-presence write <platform> business` |
| A personal profile for a platform | `@bidder-presence write <platform> personal` |
| Show it what ranks on the platform (paste search results, top profiles or competitor gigs) | `@bidder-presence research <platform> <profile-id> - <paste>` |
| Be walked through account setup, one step at a time, to go-live | `@bidder-presence setup <platform> <profile-id>` (then `- done S<n>` after each step) |
| Refresh platform profiles after a core profile changed | `@bidder-presence sync [<platform> <profile-id>]` |
| Audit and score a draft or your live profile (0–100, top 3 fixes) | `@bidder-presence review <platform> <profile-id> - <paste or screenshot>` |
| Record that it's published | `@bidder-presence live <platform> <profile-id> - <url>` |
| How to work a platform day to day | open `profiles/platforms/<platform>/<profile-id>/operating-guide.md` |

---

## 4. Process an opportunity

| You need… | Run |
|-----------|-----|
| **Guided: job → send-ready offer** (stops only for your decisions) | `@bidder-pipeline run - <anything> [--follow]` |
| Several posts at once → ranked queue | `@bidder-pipeline triage - <posts>` |
| Resume an opportunity / answer a pipeline question | `@bidder-pipeline continue <opp-id> [- <answer>]` |
| What to do now, across everything | `@bidder-pipeline today` |
| Capture only (text, image, PDF, screenshot) | `@bidder-intake ingest - <anything>` |
| Score fit and find creative bridges | `@bidder-match score <opp-id>` |
| Commit to bid / pass | `@bidder-match decide <opp-id> - <bid|pass|bridge-bid>` |
| Generate the offer package | `@bidder-offer write <opp-id>` |
| Pre-send check | `@bidder-offer review <opp-id>` |
| One follow-up after silence | `@bidder-offer followup <opp-id>` |
| Call prep / confirm scope after a call | `@bidder-offer interview <opp-id> [- <notes>]` |
| Revise after client feedback | `@bidder-offer revise <opp-id> - <feedback>` |
| Log that you submitted | `@bidder-pipeline sent <opp-id>` (or set `Stage: submitted` in the opportunity's `opportunity.md`, with `submitted <date>` in its notes) |

---

## 5. Close (end of day)

```text
@bidder-session close
```

Writes HANDOFF (Closed), refreshes NEXT/UNKNOWNS, drafts a commit message. Commits only when you ask: `@bidder-session close commit` or `close commit push`. Without closing: `@bidder-session commit`, `push` or `commit push`. Add `full` (or `whole`, `complete`, `tree`) to commit every changed file, whatever the scope.

---

## 6. Reading order (first time)

1. `README.md` — bird's-eye and quickstart.
2. `standards/20261220-BIDDER-CONVENTIONS.md` — lifecycle, gates, naming.
3. `skills/SKILL_DEPENDENCIES.md` — gate graph + the two contracts every skill honors.
4. `standards/20261220-PROFILE-STANDARD.md` — what a profile must contain.
4b. `concepts/platform-adaptation/README.md` — the 10 platforms, sales motions, cold start.
5. `standards/20261220-OFFER-STANDARD.md` — what an offer must contain, incl. creative bridging.
6. `concepts/opportunity-fit/README.md` — the fit rubric and bridge patterns.
7. `concepts/winning-playbook/README.md` — tactics T1–T25 and how wins get measured.
8. `concepts/opportunity-flow/README.md` — the guided job → offer flow, capture cards, triage and the daily queue.
