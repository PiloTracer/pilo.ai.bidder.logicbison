# Bidder OS — profiles in, opportunities out

> Your freelance/consulting work has no maintained record of what you can actually claim — and every platform makes you re-prove yourself from scratch on every job post. **Bidder OS fixes that**: one or more *profiles* (capabilities + evidence + pricing posture + voice), and a pipeline that turns those profiles into **platform presence** (profile copy, gigs, packages) on 10 freelance platforms and turns any opportunity (job post, invite, brief, quote request — text, image, PDF, screenshot) into a coherent, platform-adapted offer.

**Platforms:** Upwork · Freelancer · Fiverr · Malt · PeoplePerHour · Workana · Guru · Contra · Truelancer · Twine — registry and per-platform dossiers in `concepts/platform-adaptation/`.

**Platform:** Developed and verified on **Linux** (bash, git). Shell scripts and docs assume a POSIX environment.

**Customization:** Bidder OS is a starting point, not a fixed contract. Tailor skills, standards, and `.work.bidder/` to your workflow; after substantive changes to shared scripts, re-run `bash scripts/framework-verify.sh`.

**Works with:** Cursor, Claude Code, Codex, and any agent that reads project files.

```bash
REPO_ROOT=/path/to/project bash templates/bootstrap.sh   # 30-second setup
```

Then in chat:

```text
@bidder-bootstrap init                 # scaffold .work.bidder/ (skip if you ran bootstrap.sh above)
@bidder-session start                  # bookend the day
@bidder-profile create personal - <cv>   # core profile (or: business - <company docs>)
@bidder-profile audit                  # certify -> profiles-ready
@bidder-presence plan                  # which platforms to start on
@bidder-presence write upwork business # platform profile: copy, listings, setup, operating guide
@bidder-intake ingest - <job post>     # capture an opportunity (any format)
@bidder-match score <opp-id>           # fit vs profile + creative bridges
@bidder-offer write <opp-id>           # full offer package
@bidder-session close                  # update HANDOFF · draft commit message
```

**Lost?** → [`START_HERE.md`](START_HERE.md) · **All commands** → [Skills at a glance](#skills-at-a-glance)

---


## Framework maintenance with Agent OS

This framework checkout is an Agent OS thin client. Start engineering work with `@session-control start`, route engineering tasks through `@ai-director`, and track them in `.work/`. Source skills load through `AGENT_OS_SOURCE` in `.cursorrules`. The local verification commands are in [DOCS_TECH_STACK.md](DOCS_TECH_STACK.md).

Bidder skills continue to operate on profiles and opportunities in downstream projects. A Bidder consumer's bootstrap uses the Bidder templates and does not copy this checkout's engineering memory.

## What you get

- **Skills** — `@bidder-session`, `@bidder-bootstrap`, `@bidder-deploy-basic`, `@bidder-profile`, `@bidder-presence`, `@bidder-intake`, `@bidder-match`, `@bidder-offer`, `@bidder-review`, `@bidder-director`, `@bidder-pipeline`.
- **Guided job → offer flow** — paste a job (or a page of them) in any format: `@bidder-pipeline run` asks only for the job-page signals that move the score, stops only where the decision is yours, and hands back a send-ready offer plus a field-by-field submit sheet; `@bidder-pipeline today` tells you what to do first (`concepts/opportunity-flow/`).
- **Standards** — binding contracts (bidder conventions, profile standard, offer standard) keep agent output honest.
- **`profiles/`** — your core profiles (personal and/or business) and, under `profiles/platforms/`, the platform profile built from them for each platform you use: paste-ready copy, listings, setup checklist, and an operating guide for that platform.
- **`.work.bidder/`** — the project's pipeline memory: opportunity briefs, tracker, `gates.md`, `HANDOFF.md`, `NEXT.md`. Survives session boundaries.
- **Gates** — one global gate (`profiles-ready`); opportunities then move through a per-opportunity stage machine: `captured → qualified → drafted → submitted → won/lost/passed`. Skip a step and the agent **stops** with a redirect.
- **Winning playbook** — tactics from selection to repeat business (`concepts/winning-playbook/`); every offer records the tactics it used and `@bidder-review` measures reply, interview and close rates per platform, so you learn what wins for *you*.
- **Creative bridging** — when a profile doesn't literally fit the project, offers are built from transferable capabilities, honestly framed, and never invented (see `standards/20261220-OFFER-STANDARD.md`).

Result: every bid you send is consistent with who you actually are, adapted to the target platform, and creative only where the evidence allows.

---

## Path convention (read this once)

Three trees, never mixed: **profiles** (core personal/business profiles and the platform profiles built from them) live in a project's `profiles/`; **memory** (opportunities, HANDOFF, gates, reports) lives in its `.work.bidder/`; **framework** files (skills, standards, concepts, scripts, templates) live in this repository. `profiles/<id>/PROFILE.md` is always relative to the project root; other memory paths are relative to `.work.bidder/` (`opportunities/tracker.md` means `.work.bidder/opportunities/tracker.md`).

| Where you are | Profiles | Memory | Framework files |
|---------------|----------|--------|-----------------|
| **Consumer project** (thin client) | `your-project/profiles/` — `<id>/PROFILE.md` (personal / business) + `platforms/<platform>/<id>/` | `your-project/.work.bidder/` | `$BIDDER_SOURCE/…` (set by `@bidder-deploy-basic`) |
| **This framework repo** | none — `templates/profiles/` shows the skeleton; `/profiles/` is git-ignored here | none — `templates/work/` shows the skeleton; `.work.bidder/` is git-ignored here | repo root (`skills/`, `standards/`, …) |

```text
your-project/
├── .cursorrules                       managed Bidder OS block (+ BIDDER_SOURCE pointer)
├── profiles/
│   ├── README.md                      core profile index
│   ├── jane-doe/PROFILE.md            Kind: personal  (+ evidence/)
│   ├── acme-studio/PROFILE.md         Kind: business  (+ evidence/)
│   └── platforms/
│       ├── README.md                  platform profile index: state, sync, public URL
│       ├── upwork/acme-studio/        "the optimal business profile for Upwork"
│       └── fiverr/jane-doe/           "a personal profile for Fiverr"
└── .work.bidder/                      gates, HANDOFF, plans, opportunities, reports
```

Bootstrap always runs from the **project root**: `REPO_ROOT=/path/to/project bash <source>/templates/bootstrap.sh`.

---

## Bird's-eye — how to use Bidder OS

Bidder OS is a **gated pipeline**: profiles feed match, match feeds offer.

### Readiness

| State | Meaning | Set by |
|-------|---------|--------|
| `profiles-ready` | ≥1 profile passes the profile-standard audit | `@bidder-profile audit` (only writer) |
| Opportunity stages | per-opportunity lifecycle in `opportunities/tracker.md` | `@bidder-intake` / `@bidder-match` / `@bidder-offer` / operator |

`@bidder-offer write` requires `profiles-ready` **and** an opportunity at stage `qualified` or later. `@bidder-match score` requires `profiles-ready`. `@bidder-intake` and every `status` mode are ungated.

### The loop

```text
profile material ──► @bidder-profile create/update ──► @bidder-profile audit
                                                        │ profiles-ready
                             @bidder-presence plan/write ──► operator publishes ──► presence: live
opportunity (text/img/pdf/screenshot) ──► @bidder-intake ingest
                                                        │ stage: captured
                             @bidder-match score ──────► stage: qualified (or passed)
                                                        │ fit.md + bridges
                             @bidder-offer write ──────► stage: drafted
                                                        │ offer package
                             operator submits ─────────► stage: submitted
                             @bidder-offer followup/interview ► response: replied / interview
                             @bidder-review weekly ────► outcomes + funnel + tactic audit + profile feedback
```

---

## Skills at a glance

| Skill | Purpose | Gate |
|-------|---------|------|
| `@bidder-session` | Session open/close, context, status, scoped git ops | none |
| `@bidder-bootstrap` | Scaffold `.work.bidder/` in a project | none |
| `@bidder-deploy-basic` | Thin-client deploy of the framework into a target | none |
| `@bidder-profile` | Create/update/list/audit/migrate core profiles (personal / business) from docs & repos | promotes `profiles-ready` |
| `@bidder-presence` | Choose platforms; build and sync platform profiles (copy, listings, setup, operating guide) from a certified core profile, graded by a 0–100 setup score; research what ranks from pasted data; walk you through setup to go-live | `profiles-ready` (setup/live/status ungated) |
| `@bidder-intake` | Ingest an opportunity (text, images, PDFs, exports) into a brief | none |
| `@bidder-match` | Score fit vs profile(s); propose creative bridges | `profiles-ready` |
| `@bidder-offer` | Offer package per platform and motion, graded by a 0–100 offer score, priced against the market band, using your adopted patterns; follow-up; call prep + scope confirmation | `profiles-ready` + stage ≥ `qualified` |
| `@bidder-review` | Weekly/monthly retro; win-rate; feeds profile updates | ≥1 tracked row beyond `captured` (weekly/monthly) |
| `@bidder-pipeline` | Guided flow: paste a job → capture → fit → your decision → offer → review → submit sheet; batch triage; daily `today` queue; record `sent` | each step's own gate |
| `@bidder-director` | Route a free-form request to the right skill | routes; checks gates |

---

## How this compares

| Tool | What it does | Where Bidder OS adds value |
|------|-------------|------------------------------|
| `.cursorrules` / `AGENTS.md` | Static rules for one tool | Adds **gated workflow + memory + standards** on top |
| Plain prompts | Per-task proposals | Adds **repeatable skills** with prerequisite gates and a coherence audit |
| A CV / portfolio site | Human-only record | Profiles live **next to your work** as Markdown the agent reads, and every offer cites them |
| Job-board scrapers | Collect posts without judgment | Intake + match decide *whether* to bid, and from which profile |
| Custom system prompts | Per-session drift | One project-wide, tool-agnostic contract checked into git |
