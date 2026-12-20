# Improvement review — Bidder OS on Agent OS

**Date:** 2026-12-20 · **Requested by:** owner (`@ai-director - recommend critical improvements … resources on the web …`)
**Status:** Proposal — nothing here is implemented; each item needs an owner decision before work starts.

## Baseline (observed this session)

| Check | Result | Evidence |
|-------|--------|----------|
| Shell syntax, `framework-verify.sh`, `--self-test` (13 planted defects) | PASS | session-control start report, 2026-12-20 |
| Touch scope, blast radius, Agent OS `deploy-basic --status` | PASS / clean | same |
| Consumer managed block | refreshed to v0.4.0; `OFFER_PATTERNS.md` created | `@bidder-deploy-basic update`, 2026-12-20 |
| GitHub CI run | **not run** — `gh` unauthenticated | — |
| Behavioural evidence (scenario fixtures) | **none** — `.work/reports/` holds only README | `ls .work/reports` |

All 22 verifier checks are structural (files, sections, tokens). Nothing yet measures whether an agent following the skills produces a good setup or a good offer.

## Recommendations

### P0 — determines "better results"

| # | Improvement | Why | Concrete change | Source |
|---|-------------|-----|-----------------|--------|
| R1 | **Run the 7 scenario fixtures (M4-T4), then automate them** | Only behavioural evidence the framework can have before real outcomes arrive | 1) Run manually with Claude Code, record `.work/reports/20261220-scenarios-claude-code.md`. 2) Add a headless harness (`claude -p` or promptfoo) that runs each fixture: deterministic assertions for hard rules (price ≥ rate floor, fit weights = 100, required sections, no client contact), an LLM-rubric judge with a pinned model for quality. Keep it out of default CI (cost); run on changes to presence/offer skills and standards. | promptfoo `llm-rubric` + CI exit codes (community guides); pin judge model to avoid drift |
| R2 | **Outcome loop on real data** | Playbook tactics T1–T25 and both scores are heuristics until tracker outcomes confirm them (`.cursorrules` § Platform expertise) | `@bidder-review` reports funnel rates per platform, motion, tactic and score band (submitted → viewed → replied → interview → won); proposes weight changes only with n ≥ a stated minimum. Needs real tracker rows in the consumer project. | internal |
| R3 | **Native skill loading (resolves U3 for most clients)** | In Claude Code no `bidder-*` / Agent OS skill appears as a loadable skill; they work only because the agent reads `.cursorrules`. The Agent Skills open standard (folder + `SKILL.md`, YAML `name`/`description`) is read natively by Claude Code, Codex, Copilot, Cursor, Gemini CLI and others. | Least-disruptive: add `.claude/skills/<id>/SKILL.md` (symlink or 3-line stub pointing at `skills/<id>/skill.md`) and `CLAUDE.md` containing `@AGENTS.md`. Full adoption (rename `skill.md` → `SKILL.md`) touches the verifier and Agent OS conventions — decide upstream. Tighten each `description` to "what + use when". | agentskills.io specification; agents.md |

### P1 — professional quality

| # | Improvement | Concrete change | Source |
|---|-------------|-----------------|--------|
| R4 | **Cite official help-centre articles in dossiers; retire `estimated` where a primary source exists** | e.g. Upwork JSS: support.upwork.com article 38437458199059 (formula, 2+ contracts / 2+ clients / 24 months; sources conflict on update cadence — keep that `estimated`). Fiverr: help.fiverr.com "Achieving levels" 360010560118 and "Success score" 21965360854673 (score relative to sellers in the same price range; critically low → "low performance" label with reduced visibility; inactivity alone does not lower it). Add a `Sources:` line per fact cluster. | web search 2026-12-20 (pages not fully fetched — verify text before editing) |
| R5 | **Fix the `.cursorrules:213` contradiction** ("No live verification has been done" vs dossiers `Last verified: 2026-12-20`) | Reword to "volatile facts are checked against the cited source on the dated line; anything else is `estimated`". Protected-adjacent: owner approval. | internal |
| R6 | **Session memory cannot silently go stale** | HANDOFF still claimed v0.4.0 uncommitted after `88bc666` was pushed. Propose upstream (Agent OS `session-control` C3): on start, compare HANDOFF "uncommitted/not committed" claims with `git status`/`git log` and flag. | internal (Agent OS source change — route via `@x-director`/source repo) |
| R7 | **Task registry** | Add `.github/task-registry.json` with `BID-n` refs for M4-T3/M4-T4 and these R-items, or record a waiver; removes the per-session warning and links commits to tasks. | Agent OS `session-control` S4c |

### P2 — hygiene

| # | Improvement | Concrete change |
|---|-------------|-----------------|
| R8 | Doc drift | `.cursorrules` Change safety (2 scripts → all `scripts/*.sh`), File Layout (add `.work/`, `.github/`, `.opencode/`, `DOCS_TECH_STACK.md`, gate wrappers); verifier check 10 "both scripts" → all scripts (protected file). |
| R9 | Vendored MCP server | `.opencode/mcp/project-mcp/mcp_server.py` is a byte-identical copy of the Agent OS file; resolve from `AGENT_OS_SOURCE` like the gate wrappers, or add a verifier drift check. |
| R10 | Machine-bound paths | `AGENT_OS_SOURCE`, `opencode.json` absolute/relative mix: document the required layout in `DOCS_TECH_STACK.md` §3, or read from an env var with the file value as fallback. |

## Not recommended

- Scraping or automating platforms, or buying proposal-template packs: forbidden by `.cursorrules` (Contact a client) and ToS, and generic templates conflict with the profile-evidence model.
- Adding platforms without an owner decision (ADR 001).

## Sources

- Agent Skills specification — https://agentskills.io/ · https://github.com/agentskills/agentskills
- AGENTS.md — https://agents.md/
- promptfoo eval harness for agent prompts — https://dev.to/jonesrussell/build-an-eval-harness-for-184-ai-agent-prompts-with-promptfoo-13ac
- Upwork JSS — https://support.upwork.com/hc/en-us/articles/38437458199059-How-is-my-Job-Success-Score-calculated
- Upwork proposal guidance — https://www.upwork.com/resources/how-to-create-a-proposal-that-wins-jobs · https://www.upwork.com/resources/why-are-my-proposals-not-being-viewed
- Fiverr levels — https://help.fiverr.com/hc/en-us/articles/360010560118-Achieving-levels
- Fiverr Success score — https://help.fiverr.com/hc/en-us/articles/21965360854673-Success-score

## Next action

Owner picks items; first recommended: R1 step 1 (`examples/scenarios/README.md`).
