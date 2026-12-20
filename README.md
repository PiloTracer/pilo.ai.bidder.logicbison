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
@bidder-session start                  # bookend the day
@bidder-bootstrap init                 # scaffold .work.bidder/
@bidder-profile create - <docs|repo>   # build a profile from your material
@bidder-profile audit                  # certify -> profiles-ready
@bidder-presence plan                  # which platforms to start on
@bidder-presence write upwork          # platform profile copy + listings
@bidder-intake ingest - <job post>     # capture an opportunity (any format)
@bidder-match score <opp-id>           # fit vs profile + creative bridges
@bidder-offer write <opp-id>           # full offer package
@bidder-session close                  # update HANDOFF · draft commit message
```

**Lost?** → [`START_HERE.md`](START_HERE.md) · **All commands** → [Skills at a glance](#skills-at-a-glance)

---

## What you get

- **Skills** — `@bidder-session`, `@bidder-bootstrap`, `@bidder-deploy-basic`, `@bidder-profile`, `@bidder-presence`, `@bidder-intake`, `@bidder-match`, `@bidder-offer`, `@bidder-review`, `@bidder-director`.
- **Standards** — binding contracts (bidder conventions, profile standard, offer standard) keep agent output honest.
- **`.work.bidder/`** — the project's memory: profiles, opportunity briefs, tracker, `gates.md`, `HANDOFF.md`, `NEXT.md`. Survives session boundaries.
- **Gates** — one global gate (`profiles-ready`); opportunities then move through a per-opportunity stage machine: `captured → qualified → drafted → submitted → won/lost/passed`. Skip a step and the agent **stops** with a redirect.
- **Winning playbook** — tactics from selection to repeat business (`concepts/winning-playbook/`); every offer records the tactics it used and `@bidder-review` measures reply, interview and close rates per platform, so you learn what wins for *you*.
- **Creative bridging** — when a profile doesn't literally fit the project, offers are built from transferable capabilities, honestly framed, and never invented (see `standards/20261220-OFFER-STANDARD.md`).

Result: every bid you send is consistent with who you actually are, adapted to the target platform, and creative only where the evidence allows.

---

## Path convention (read this once)

Docs often show paths like `.work.bidder/START_HERE.md`. That applies when Bidder OS lives **inside** a consumer project. When the **git root is this framework repository**, the same files sit at the repo root **without** the prefix.

| Layout | Where Bidder OS lives | Example |
|--------|------------------------|---------|
| **Nested** (typical) | `your-project/.work.bidder/` + source repo elsewhere | `.work.bidder/profiles/` |
| **Self-hosted** (this repo) | git root *is* the tree | `profiles/` example, `skills/` |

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
| `@bidder-profile` | Create/update/list/audit operator profiles from docs & repos | promotes `profiles-ready` |
| `@bidder-presence` | Choose platforms; draft platform profile copy + listings from a certified profile | `profiles-ready` |
| `@bidder-intake` | Ingest an opportunity (text, images, PDFs, exports) into a brief | none |
| `@bidder-match` | Score fit vs profile(s); propose creative bridges | `profiles-ready` |
| `@bidder-offer` | Offer package per platform and motion; follow-up; call prep + scope confirmation | `profiles-ready` + stage ≥ `qualified` |
| `@bidder-review` | Weekly/monthly retro; win-rate; feeds profile updates | ≥1 tracked outcome or draft |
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
