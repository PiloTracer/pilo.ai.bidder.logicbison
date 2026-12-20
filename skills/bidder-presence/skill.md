---
name: bidder-presence
description: >-
  Build and keep the operator's public presence on each freelance
  platform: choose which platforms to be on, then draft the platform
  profile copy (headline, overview, rate, skills, portfolio items) and
  productized listings (Fiverr gigs, Upwork Project Catalog, PeoplePerHour
  Hourlies, Contra services) from a certified profile's evidence.
  Modes: plan (rank platforms for each profile; writes
  plans/plan_presence.md), write <platform> [profile-id] (draft the
  profile copy + listings package), review <platform> (audit a draft or
  a live profile against the dossier), live <platform> - <url> (record
  that the operator published it), status (read-only presence ledger).
  Requires profiles-ready for plan/write/review. Never publishes: the
  operator copies the package into the platform.
---

# bidder-presence

**Purpose:** On every platform the client sees the **platform profile** before any proposal, and on `inbound`/`listing` platforms (Fiverr, Malt, Contra, Upwork invites and Catalog, PeoplePerHour Hourlies) the profile or listing **is** the offer. This skill turns a certified Bidder OS profile into platform-ready copy, so the public profile says the same evidenced things the offers will say.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (every generated document opens with a Status/Needs header and ends with one `## Next action`).

Sources (binding): `standards/20261220-PROFILE-STANDARD.md` (what may be claimed), `concepts/winning-playbook/README.md` §7 (T22–T25, presence tactics), `concepts/platform-adaptation/README.md` (motions, cold start, invariants), `concepts/platform-adaptation/platforms/<slug>.md` § Platform profile & listings (fields and limits).

---

## I0 — Gate pre-check

1. `.work.bidder/gates.md`: `profiles-ready` must start with `PASS` for `plan`, `write`, `review`. Not met →

```text
BLOCKED (prerequisite): profiles-ready not confirmed
  Required state: .work.bidder/gates.md with profiles-ready PASS
  Current state: <what was found>
  To proceed: @bidder-profile audit
```

2. `<platform>` must be a registry slug other than `generic` (registry: `concepts/platform-adaptation/README.md`). Unknown slug → stop and list the valid slugs.
3. `profile-id` must name a `Certified` profile in `profiles/README.md`. Omitted and exactly one certified profile → use it; several → ask one question (`**Needs your answer:**`), never guess.
4. Presence ledger `.work.bidder/platforms/README.md` missing → create it with the schema in § Presence ledger (the only file this skill creates outside `platforms/<slug>/`).

---

## Modes

### plan — where to be present

1. Read every certified PROFILE.md (capabilities, pricing posture, constraints incl. languages and timezone) and every dossier.
2. For each profile, score each platform **advisory 0–5** on four lines, showing the reason per line:
   - **Demand fit** — dossier's software/domain fit vs the profile's domains.
   - **Price fit** — the dossier's budget culture vs the profile's posture band and floor (net of the platform fee).
   - **Motion fit** — can the operator serve the platform's motions (e.g. productizable scopes for `listing`; market language for Malt/Workana)?
   - **Cost to enter** — fees, bid currency, paid tiers, review/approval wait.
3. Recommend **2–3 platforms to start** (registry § Cold start: concentrate) and an order. Others are listed as `later` or `skip` with one-line reasons. Language or market requirements outside the profile (e.g. FR for Malt France) are named as gaps, never assumed.
4. Write `.work.bidder/plans/plan_presence.md` (clarity contract, Status `In review`). Its `## Next action` is the first `write`.
5. The ranking advises; the operator decides. Record the operator's choice in the plan when stated.

### write — draft the platform package

`@bidder-presence write <platform> [profile-id]`

Load the PROFILE.md, the platform dossier, and `reference/PLATFORM_NOTES.md` (dated entries override). Write under `.work.bidder/platforms/<platform>/<profile-id>/`:

| File | Content |
|------|---------|
| `profile-copy.md` | Every field the dossier's § Platform profile & listings names, in the order the platform shows them: headline/title, overview/about (first lines = the client's outcome + strongest proof point), rate (point inside the posture band; net of fee ≥ floor shown), skills/tags (ordered by evidenced strength), languages, portfolio items (one per proof point, each with title + 2–3 line description + evidence path). Field limits from the dossier are respected; limits tagged `estimated` are noted for the operator to confirm. |
| `listings.md` | Only on platforms with a `listing` motion. One listing per **evidenced capability cluster**: title, category/tags, package tiers (deliverables · delivery days · revisions · price from the band), extras, requirements (what the buyer must provide), **not included** list (scope shield), FAQ. A cluster without evidence gets no listing. |
| `setup-checklist.md` | The non-copy work the operator must do on the platform: verifications, membership/tier choice and its cost (`estimated`), profile photo, payment method, availability, notification/search alerts per the dossier's § Search & discovery, cold-start plan (first 1–3 small scopes). Each item is a checkbox the operator ticks. |
| `claims-map.md` | Every claim in `profile-copy.md` and `listings.md` → PROFILE.md path:line of the evidence. Rows `evidenced` or `assumption`; assumptions must not appear in public copy as facts. |

Then:

1. **Voice pass** against the profile's voice section; write in the platform's market language when the dossier requires it and the profile lists it as native — otherwise flag a language gap.
2. **Audit** (same table as `review`); fix and re-run; a third fail on the same check stops with the finding surfaced.
3. Ledger row → `drafted` (date, profile-id, package path).
4. Report the paths, audit result, and the next step (the operator pastes the copy into the platform, then runs `live`).

### review — audit a draft or a live profile

`@bidder-presence review <platform> [profile-id] [- <pasted live profile text or screenshot>]`

Run the audit on the drafted package, or on the operator's pasted live profile (stored in `platforms/<platform>/<profile-id>/source/` as received):

| # | Check |
|---|-------|
| 1 | Every public claim has an `evidenced` row in `claims-map.md`; no invented clients, metrics, reviews, certifications, or badges |
| 2 | Rate / package prices inside the posture band; net of the platform fee ≥ floor |
| 3 | Headline and opening lines name an outcome for a client, not a self-description |
| 4 | Every field the dossier lists is present; known limits respected |
| 5 | Listings carry requirements + not-included lists |
| 6 | Voice rules respected; banned phrases absent; AI-artifact scan run and findings reported |
| 7 | Language matches the market or the gap is flagged |
| 8 | No client PII unless the operator cleared it |

Report `[PASS]/[FAIL]` per check with `path:L<n>` evidence. Fixes to a live profile are proposals under `**Needs your approval:**`.

### live — record publication

`@bidder-presence live <platform> [profile-id] - <public profile URL>`

Operator-stated only: the operator says it is published. Record `live`, the URL and the date in the ledger. Optionally copy the URL into the PROFILE.md § Platform assets via `@bidder-profile update` (propose; don't edit the profile from here).

### status

Read-only: the presence ledger, drafts older than 14 days not marked `live`, and `live` rows whose profile changed after the package was drafted (copy may be stale → suggest `review`).

---

## Presence ledger (`.work.bidder/platforms/README.md`)

```text
# Platform presence — ledger
Status: <date of last change>
Needs: <drafts awaiting publication, or none>

| Platform | Profile id | State | Package | Public URL | Updated |
|----------|------------|-------|---------|------------|---------|
| upwork | senior-backend | drafted | platforms/upwork/senior-backend/ | — | 2026-12-20 |

State tokens (exact): `drafted` (written by `@bidder-presence write`), `live` (written by `@bidder-presence live`, operator-stated).

## Next action
<one command>
```

A platform absent from the ledger has no presence. `@bidder-match` and `@bidder-offer` read this ledger and **warn** (never block) when the opportunity's platform has no `live` row: the operator may already have a profile that predates Bidder OS — record it with `live` to silence the warning.

---

## Hard rules

- Build only from certified profiles; public copy claims nothing the profile doesn't evidence.
- Never publish, post, or log in: the operator copies the package into the platform.
- Rates and package prices come from the pricing posture band; never undercut the floor to "get the first review" — scope smaller instead (registry § Cold start).
- Never write fake reviews, testimonials, badges, or request review swaps; never advise breaking a platform's terms (off-platform payment, multiple accounts, review manipulation).
- One Bidder OS profile per platform profile / specialized profile; don't merge unrelated profiles into one headline.

## Anti-patterns

- A headline that describes the operator ("Experienced full-stack developer") instead of a client outcome.
- Ten half-filled platforms instead of two complete ones.
- Fiverr gigs or Hourlies for capabilities with no evidence.
- Copying the same overview to every platform regardless of its motion, market language, or field limits.
- Marking `live` without an operator statement.
