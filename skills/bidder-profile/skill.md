---
name: bidder-profile
description: >-
  Create and maintain the operator's core profiles — personal and/or
  business — in the project's profiles/ directory: capabilities,
  evidence, proof points, constraints, pricing posture, voice, and what
  is publishable. Every platform profile and offer is built from them.
  Modes: create <personal|business> (build a profile from documents, a
  local repo, PDFs, images, or pasted text), update (fold new evidence
  in), list (every core and platform profile with audit/sync state),
  audit (verify against the profile standard; the ONLY writer that
  promotes or demotes the global profiles-ready gate), migrate (move a
  legacy .work.bidder/profiles layout to profiles/), status (read-only).
  Ungated; audit produces the gate that bidder-presence, bidder-match
  and bidder-offer consume.
---

# bidder-profile

**Purpose:** Keep the operator's claimed capabilities honest and current. A profile is the single source of truth every offer is built from: what the operator can do, what proves it, what they will not do, what they charge, and how they write.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (every PROFILE.md opens with a Status/Needs header and closes with one `## Next action`).

Schema (binding): `standards/20261220-PROFILE-STANDARD.md`. Platform profiles built from these: `standards/20261220-PLATFORM-PROFILE-STANDARD.md` (written by `@bidder-presence`).

**Where profiles live (binding):** in the operator's project root — `profiles/README.md` (core index), `profiles/<id>/PROFILE.md` + `evidence/`, and `profiles/platforms/` for platform profiles. Never inside `.work.bidder/`, never in the Bidder OS source. Gate state stays in `.work.bidder/gates.md`.

---

## I0 — Resolution

| Input | Resolution |
|-------|------------|
| path or repo | read docs, code manifests, READMEs; treat as evidence corpus |
| PDF / image / paste | extract text; store a copy under `profiles/<id>/evidence/source/` |
| profile-id (update) | `profiles/<id>/PROFILE.md` must exist, else redirect to `create` |
| kind (create) | `personal` or `business`; omitted → infer only when the material is unambiguous (a CV → `personal`; a company deck/site → `business`) and say so; otherwise one `**Needs your answer:**` |

**Layout check (every mode except `migrate`):** `profiles/README.md` missing →
- `.work.bidder/profiles/*/PROFILE.md` or `.work.bidder/platforms/<platform>/` exists → stop: `legacy profile layout — run @bidder-profile migrate`.
- otherwise → `To proceed: @bidder-bootstrap init` (it scaffolds `profiles/` and `profiles/platforms/`).

One operator, many profiles. Profile ids: kebab-case, scoped by domain or seniority (e.g. `senior-backend`, `data-ml-ops`, `tech-writing`).

**Paired personal/business profiles.** An operator may run in two shapes from one corpus: a personal profile (`Kind: personal`) (skill-level capabilities and proof) and a business/studio profile (`Kind: business`; delivery shapes, engagement models, compliance rules). Build both; do not duplicate: keep the split above, cross-reference each other by path in §1, and honor the operator's public-name rule (often: public surfaces name exactly one person). Bid from exactly one profile per opportunity — whichever shape the buyer's surface shows.

---

## Modes

### create — build a profile from material

`@bidder-profile create <personal | business> [<profile-id>] - <path | repo | paste>`

Id when omitted: personal → the operator's name in kebab-case (`jane-doe`); business → the business name (`acme-studio`); a second profile of the same kind gets a domain suffix (`jane-doe-writing`). Creates `profiles/<id>/PROFILE.md` + `evidence/source/` and a row in `profiles/README.md` (Kind, `Draft`). When a profile of the other kind already exists from the same corpus, add the `Pair:` line to both.

1. Read the corpus (path/repo/paste). Inventory: domains, tools, years, projects, outcomes, artifacts (links, repos, decks).
2. Draft `profiles/<id>/PROFILE.md` per the standard:
   - **Capabilities** table: domain · capability · proficiency (`emerging|proficient|expert`) · evidence path.
   - **Proof points**: dated, each citing evidence; outcomes tagged `measured|estimated|assumption`.
   - **Constraints**: timezone, rate floor, concurrency cap, domains declined, compliance limits.
   - **Pricing posture**: rate bands per engagement type (fixed/hourly/retainer), currency, walk-away floor.
   - **Voice**: tone rules, signature phrasing, banned phrases, language(s).
   - **Platform assets**: profile URLs on any registry platform, portfolio links. Mark which proof points and portfolio items are **publishable** on public surfaces. Public platform copy is not written here — that is `@bidder-presence write <platform> <id>` once the profile is certified.
3. File anything unevidenced as `unknown` — never as a capability.
4. Copy raw source material into `profiles/<id>/evidence/source/`.
5. Report: capability count, evidence gaps (each becomes an UNKNOWNS.md entry or a `**Needs your answer:**` item).

### update — fold new evidence in

1. Read the new source + existing PROFILE.md.
2. Apply diffs: add capabilities/proof points with evidence; refresh pricing posture or voice only when the source speaks to it.
3. **Never delete** a capability or evidence path without operator confirmation — removals go to `**Needs your approval:**` with `path:L<n>` cites.
4. Bump the profile's `Last audit` note to `stale` if evidence changed materially (a certified profile stays PASS until the next audit runs).
5. Report added/changed/stale rows.

### list

Read-only, two tables:

1. **Core profiles** from `profiles/README.md`: id · kind · domains · audit state · last audit · proof-point count.
2. **Platform profiles** from `profiles/platforms/README.md`: platform · profile id · kind · state (`drafted`/`live`) · sync (`current`/`stale`, recomputed against each core profile's Certified date) · public URL.

Close with the most useful next step: a `stale` sync → `@bidder-presence sync`; no platform profiles → `@bidder-presence plan`.

### migrate — move a legacy layout to `profiles/`

`@bidder-profile migrate` — for projects bootstrapped before profiles moved to the project root. The operator's invocation is the request for these moves; nothing is deleted.

1. Inventory `.work.bidder/profiles/` and `.work.bidder/platforms/`. Nothing real there (only template READMEs) → report `nothing to migrate`, scaffold `profiles/` from `templates/profiles/` if missing, stop.
2. `profiles/<id>/` already exists for a profile being moved → stop for that id and report the conflict; never merge two profile folders.
3. Move each legacy `.work.bidder/profiles/<id>/` → `profiles/<id>/` and each `.work.bidder/platforms/<platform>/<id>/` → `profiles/platforms/<platform>/<id>/` (`git mv` when tracked, so history follows).
4. Rebuild `profiles/README.md` and `profiles/platforms/README.md` from the templates' schemas, carrying every row over; add the `Kind` column (`personal`/`business` from each profile's `Kind:` line; missing → one `**Needs your answer:**` listing the ids), and for platform rows `Sync` and `Source audit`.
5. Replace the old index files with a pointer (`profiles moved to ../../profiles/ — see profiles/README.md`). Update path references in `.work.bidder/gates.md` evidence and in open `fit.md`/`brief.md` files; reports of record are never rewritten.
6. Report every move (old → new) and every rewritten reference with `path:L<n>`.

### audit — certify (only writer of `profiles-ready`)

Run the profile-standard checklist against each profile (or the named one):

| # | Check |
|---|-------|
| 1 | Every capability row cites an evidence path that resolves |
| 2 | Every proof point is dated and cites evidence |
| 3 | Pricing posture filled (bands + floor + currency) |
| 4 | Voice section filled (tone, banned phrases, languages) |
| 5 | Constraints section filled (at minimum: rate floor, concurrency) |
| 6 | No `unknown` masquerading as capability |
| 7 | Status/Needs/Kind header present; `## Next action` present |

- All pass → (check 7 includes the `Kind:` line) set the profile's header to `Status: Certified (<date>)` (the token `standards/20261220-PROFILE-STANDARD.md` § Document shape defines), set its index row's audit state to `Certified`, and **promote** `profiles-ready` to PASS in `.work.bidder/gates.md` with evidence = the profile path (`profiles/<id>/PROFILE.md`). A new Certified date makes the platform profiles built from the old one `stale`: list them in the report with `@bidder-presence sync <platform> <id>` as the follow-up.
- Any fail → profile stays `Draft`; if no profile is certified, **demote** `profiles-ready` to `NOT MET` and list the failures as the profile's `## Next action`.
- **Unknown constraints are a fail, not a workaround:** when a check-5 field (rate floor, concurrency) is genuinely absent from the corpus and the operator's canon forbids inventing numbers, check 5 fails, the profile stays `Draft`, and each gap is filed in UNKNOWNS.md with a resolution path and surfaced in the profile's `Needs:` header. Certification waits for the operator ruling; the ledger stays honest.

### status

Read-only: gate state, per-profile audit state, last audit dates, open evidence gaps. It also reports two kinds of old text, and changes neither:

1. **Evidence copies.** When `profiles/README.md` names a source of truth outside the project, compare each file in `profiles/<id>/evidence/source/` with the file of the same name in that folder (`cmp`). List those that differ, and those without a source of that name. Suggest `@bidder-profile update <id> - <source>`. A source folder that cannot be read is reported, not guessed.
2. **Offers.** When the project has the Bidder MCP and its mode is `database`, call `get_profiles` and list the unsent offers written from an older profile (`concepts/opportunity-store/README.md` §6).

---

## Pricing posture rules (binding)

- Marketplace listings structurally require a rate. A marketplace **display rate** is a listing signal or a floor for the advertised scope — not necessarily a billing rate. Record each lane's treatment (display vs billed) in the pricing-posture table.
- A **derivable** walk-away floor (e.g. the cheapest bounded package, with the canon rule cited) may be recorded as a floor. An **unstated** floor or concurrency cap stays `unknown` and routes to UNKNOWNS.md with a resolution path. Never invent a number to fill a pricing or constraint field.

---

## Evidence rules (binding)

- Evidence = something resolvable: a file path, repo path + ref, URL, or dated document. "I know React" is not evidence; "shipped X at repo/commit Y" is.
- Evidence that cannot be checked is tagged `assumption` and may not support pricing or seniority claims.
- Client-identifying data stays in evidence files, never in HANDOFF or offers, unless the operator says otherwise.

---

## Anti-patterns

- Inventing capabilities to fill a table — mark `unknown` instead.
- Certifying a profile whose evidence paths do not resolve.
- Deleting evidence or capabilities silently on update.
- Hand-editing `profiles-ready` in gates.md — only audit writes it.
- One mega-profile mixing unrelated domains; split into scoped profiles.
