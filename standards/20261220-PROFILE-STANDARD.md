# Profile Standard

Binding schema for **core profiles**: `profiles/<profile-id>/PROFILE.md` in the operator's project. `@bidder-profile` writes to it; `@bidder-profile audit` certifies against it; `@bidder-presence`, `@bidder-match` and `@bidder-offer` read from it.

## Location (binding)

Core profiles live at the **project root** of the operator's project (the thin client) — `<project>/profiles/<profile-id>/PROFILE.md` with `evidence/` beside it — not inside `.work.bidder/`, and never in the Bidder OS source. `profiles/README.md` is the core index. Platform profiles derived from them live under `profiles/platforms/` (`20261220-PLATFORM-PROFILE-STANDARD.md`). `bootstrap.sh` creates `profiles/README.md` and `profiles/platforms/README.md`; `@bidder-profile create` creates each `profiles/<profile-id>/`.

## Document shape

Every PROFILE.md opens with the Status/Needs header (≤4 lines) and closes with exactly one `## Next action`.

```text
# Profile: <id> — <one-line positioning>
Status: Draft | Certified | Stale            (date of last audit)
Needs:  <what the operator must supply>, or none
Kind:   personal | business
```

**Kind (binding).** `personal` — one individual, first person, skill-level capabilities and proof. `business` — a studio/company the operator runs: delivery shapes, engagement models, compliance rules, and the public-name rule (who is named on public surfaces). Kind decides which account the profile maps to on each platform (`20261220-PLATFORM-PROFILE-STANDARD.md` rule 3). A profile without a `Kind:` line fails audit check 7.

Paired profiles: one operator may certify a personal and a business profile from the same corpus. They must not duplicate — the personal profile carries skill-level capabilities and proof; the business profile carries delivery shapes and engagement/compliance rules — and they cross-reference each other by path in §1 (`Pair: profiles/<other-id>/PROFILE.md`).

## Required sections

### 1. Identity & positioning
- Handle/name used on platforms; positioning statement (one sentence: who you are, for whom, with what outcome).
- Seniority band and years of relevant experience (`measured` when derivable from evidence).

### 2. Capabilities (the core table)

| Domain | Capability | Proficiency | Evidence |
|--------|-----------|-------------|----------|
| e.g. backend | REST API design & integration | expert | `evidence/projects/orders-api.md` |

Rules:
- **Proficiency** ∈ `emerging | proficient | expert`. `emerging` counts at half weight in match scoring; `unknown` is not a proficiency — such rows don't exist.
- **Evidence** must resolve to a file path, repo path + ref, dated document, or URL. "Familiar with" is not evidence.
- One capability per row; no compound rows ("backend + devops").

### 3. Proof points

Dated, outcome-oriented, each citing evidence:

```text
- 2024 — Cut order-sync latency 40% for a 3PL client (measured; evidence/projects/orders-sync.md)
```

Tags: `measured | estimated | assumption`. Assumptions may support positioning but never pricing or seniority claims. No client PII in the proof line unless the operator explicitly cleared it.

### 4. Constraints

- Rate floor (walk-away number) + currency.
- Timezone & working hours; concurrency cap (max simultaneous engagements).
- Declined domains (hard no's) and compliance limits (NDA-sensitive, export-control, etc.).

Unknown handling (binding): a constraint the corpus does not state stays `unknown` with a resolution path — never a fabricated number. While a check-5 field (rate floor, concurrency) is `unknown`, audit check 5 fails, the profile stays `Draft`, and the gap is surfaced in the `Needs:` header and in `UNKNOWNS.md`. A derivable floor (e.g. cheapest bounded package) may be recorded with the derivation cited.

### 5. Pricing posture

| Engagement type | Band | Presentation |
|-----------------|------|--------------|
| e.g. fixed-scope build | $X–$Y | milestone breakdown |
| e.g. hourly consult | $Z–$W/h | hourly |

- Bands come from the operator's stated material, never invented. Empty posture → audit check 3 fails.
- A marketplace **display rate** is a listing signal or floor for the advertised scope, not necessarily a billing rate; record the lane's treatment (display vs billed).
- The offer's price is a point inside the band, floored by the constraint's rate floor.

### 6. Voice

- Tone rules (formality, sentence length, emoji policy).
- Signature phrasing to use; **banned phrases** ("delve", "leverage", "I am writing to…", hedge-stacking).
- Language(s) the operator writes in natively.

### 7. Platform assets

Per platform: profile URL, portfolio links, response-time norm, connects/bid budget if applicable. Which items are **publishable** on public surfaces (and which are held back) is decided here — platform profiles only use publishable items. Public platform copy itself is not written here: it lives in `profiles/platforms/<platform>/<profile-id>/` (`@bidder-presence write`).

## Audit checklist (what `@bidder-profile audit` verifies)

1. Every capability row cites resolvable evidence.
2. Every proof point is dated and cites evidence.
3. Pricing posture filled (bands + floor + currency).
4. Voice section filled (tone, banned phrases, languages).
5. Constraints filled (at minimum rate floor + concurrency).
6. No `unknown` masquerading as a capability.
7. Status/Needs/Kind header + `## Next action` present.

All pass → profile `Certified`, `profiles-ready` promoted (if this is the first or a better certified profile). Any fail → `Draft`, failures listed in `## Next action`.

## Freshness

- Materially changed evidence (new project, new domain) → profile marked `Stale`; `profiles-ready` stays PASS until the next audit re-verifies (demotion only on audit failure).
- A new Certified date on a core profile makes every platform profile built from an older date `stale` in `profiles/platforms/README.md`; `@bidder-presence sync` refreshes them.
- `@bidder-review weekly` suggestions route here as `@bidder-profile update` proposals — advisory, operator-approved.
