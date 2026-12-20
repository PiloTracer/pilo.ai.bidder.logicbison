---
name: bidder-profile
description: >-
  Maintain one or more operator profiles: capabilities, evidence, proof
  points, constraints, pricing posture, and voice. Modes: create (build
  a profile from documents, a local repo, PDFs, images, or pasted text),
  update (fold new evidence into an existing profile), list (index of
  profiles with audit state), audit (verify the profile against the
  profile standard; the ONLY writer that promotes or demotes the global
  profiles-ready gate), status (read-only). Ungated; audit produces the
  gate that bidder-match and bidder-offer consume.
---

# bidder-profile

**Purpose:** Keep the operator's claimed capabilities honest and current. A profile is the single source of truth every offer is built from: what the operator can do, what proves it, what they will not do, what they charge, and how they write.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (every PROFILE.md opens with a Status/Needs header and closes with one `## Next action`).

Schema (binding): `standards/20261220-PROFILE-STANDARD.md`.

---

## I0 — Resolution

| Input | Resolution |
|-------|------------|
| path or repo | read docs, code manifests, READMEs; treat as evidence corpus |
| PDF / image / paste | extract text; store a copy under `profiles/<id>/evidence/source/` |
| profile-id (update) | `profiles/<id>/PROFILE.md` must exist, else redirect to `create` |

One operator, many profiles. Profile ids: kebab-case, scoped by domain or seniority (e.g. `senior-backend`, `data-ml-ops`, `tech-writing`).

**Paired individual/business profiles.** An operator may run in two shapes from one corpus: an individual profile (skill-level capabilities and proof) and a business/studio profile (delivery shapes, engagement models, compliance rules). Build both; do not duplicate: keep the split above, cross-reference each other by path in §1, and honor the operator's public-name rule (often: public surfaces name exactly one person). Bid from exactly one profile per opportunity — whichever shape the buyer's surface shows.

---

## Modes

### create — build a profile from material

1. Read the corpus (path/repo/paste). Inventory: domains, tools, years, projects, outcomes, artifacts (links, repos, decks).
2. Draft `profiles/<id>/PROFILE.md` per the standard:
   - **Capabilities** table: domain · capability · proficiency (`emerging|proficient|expert`) · evidence path.
   - **Proof points**: dated, each citing evidence; outcomes tagged `measured|estimated|assumption`.
   - **Constraints**: timezone, rate floor, concurrency cap, domains declined, compliance limits.
   - **Pricing posture**: rate bands per engagement type (fixed/hourly/retainer), currency, walk-away floor.
   - **Voice**: tone rules, signature phrasing, banned phrases, language(s).
   - **Platform assets**: profile URLs on any registry platform, portfolio links. Public platform copy is not written here — that is `@bidder-presence write <platform>` once the profile is certified.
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

Read-only table from `profiles/README.md` index: id · domains · audit state · last audit date · proof-point count.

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
| 7 | Status/Needs header present; `## Next action` present |

- All pass → set the profile's header to `Status: Certified (<date>)` (the token `standards/20261220-PROFILE-STANDARD.md` § Document shape defines), set its index row's audit state to `Certified`, and **promote** `profiles-ready` to PASS in `gates.md` with evidence = the profile path.
- Any fail → profile stays `Draft`; if no profile is certified, **demote** `profiles-ready` to `NOT MET` and list the failures as the profile's `## Next action`.
- **Unknown constraints are a fail, not a workaround:** when a check-5 field (rate floor, concurrency) is genuinely absent from the corpus and the operator's canon forbids inventing numbers, check 5 fails, the profile stays `Draft`, and each gap is filed in UNKNOWNS.md with a resolution path and surfaced in the profile's `Needs:` header. Certification waits for the operator ruling; the ledger stays honest.

### status

Read-only: gate state, per-profile audit state, last audit dates, open evidence gaps.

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
