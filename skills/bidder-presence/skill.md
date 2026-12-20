---
name: bidder-presence
description: >-
  Build and maintain the operator's platform profiles: for each freelance
  platform, the public profile (and listings) derived from one certified
  core profile — personal or business. Writes
  profiles/platforms/<platform>/<profile-id>/ in the operator's project:
  PLATFORM_PROFILE.md, paste-ready profile-copy.md, listings.md (Fiverr
  gigs, Upwork Project Catalog, PeoplePerHour Hourlies, Contra services),
  setup-checklist.md, operating-guide.md (how to find work, bid, deliver
  and grow on that platform) and claims-map.md. Modes: plan (rank
  platforms per core profile), write <platform> <personal|business|id>,
  sync (rebuild after the core profile changed), review (audit a draft or
  the live profile), live (record publication), status. Requires
  profiles-ready for plan/write/sync/review. Never publishes: the operator
  copies the package into the platform.
---

# bidder-presence

**Purpose:** On every platform the client sees the **platform profile** before any proposal, and on `inbound`/`listing` platforms (Fiverr, Malt, Contra, Upwork invites and Catalog, PeoplePerHour Hourlies) the profile or listing **is** the offer. This skill turns a certified core profile into the strongest platform profile that platform allows — "the optimal business profile for Upwork", "a personal profile for Fiverr" — and keeps it in step with the core profile as it grows.

Honors the **operator handoff contract** (`skills/SKILL_DEPENDENCIES.md`) and the **document clarity contract** (every generated document opens with a Status/Needs header and ends with one `## Next action`).

Sources (binding): `standards/20261220-PLATFORM-PROFILE-STANDARD.md` (layout, derivation rules, files, audit), `standards/20261220-PROFILE-STANDARD.md` (what may be claimed), the platform dossier `concepts/platform-adaptation/platforms/<slug>.md` (fields, limits, account types, ranking signals, search, fees, red flags), `concepts/platform-adaptation/README.md` (motions, cold start, invariants), `concepts/winning-playbook/README.md` (T1–T25). Dated `.work.bidder/reference/PLATFORM_NOTES.md` entries override the dossier.

---

## I0 — Resolution and gate pre-check

1. **Layout.** Platform profiles live at `profiles/platforms/` in the operator's project root. If `profiles/` is missing and `.work.bidder/profiles/` or `.work.bidder/platforms/` holds real profiles → stop: `legacy profile layout — run @bidder-profile migrate`. If `profiles/platforms/README.md` is missing (older bootstrap) → create it from `templates/profiles/platforms/README.md.template` (the only file this skill creates outside `profiles/platforms/<platform>/<id>/`).
2. **Gate.** `.work.bidder/gates.md`: `profiles-ready` must start with `PASS` for `plan`, `write`, `sync`, `review`. Not met →

```text
BLOCKED (prerequisite): profiles-ready not confirmed
  Required state: .work.bidder/gates.md with profiles-ready PASS
  Current state: <what was found>
  To proceed: @bidder-profile audit
```

3. **Platform.** `<platform>` must be a registry slug other than `generic`. Unknown slug → stop and list the valid slugs. Accept the platform's common name too (`Upwork` → `upwork`, `PPH` → `peopleperhour`).
4. **Which core profile** (third argument):

| Argument | Resolves to |
|----------|-------------|
| `<profile-id>` | that profile; it must be `Certified` in `profiles/README.md` |
| `personal` / `business` | the one `Certified` core profile with that `Kind:`; none → BLOCKED with `@bidder-profile create <kind> - <source>`; several → one `**Needs your answer:**` naming them |
| omitted | the only certified profile; several → one `**Needs your answer:**`, never a guess |

5. **Account type.** Read the dossier's **Account types** line for the resolved kind. A business profile on a platform whose account types are `unknown` or individual-only is still drafted, but `PLATFORM_PROFILE.md` says so in `Needs:` and `setup-checklist.md` item 1 is the verification step (docs URL from the registry). Never claim an agency/company account exists on the platform without the dossier saying so.

---

## Modes

### plan — where to be present

1. Read every certified core profile (kind, capabilities, pricing posture, constraints incl. languages, timezone, public-name rule) and every dossier.
2. For each core profile, score each platform **advisory 0–5** on five lines, showing the reason per line:
   - **Demand fit** — the dossier's software/domain fit vs the profile's domains.
   - **Price fit** — the dossier's budget culture vs the profile's band and floor (net of the platform fee).
   - **Motion fit** — can the operator serve the platform's motions (productizable scopes for `listing`; market language for Malt/Workana)?
   - **Kind fit** — does the platform suit this kind (business → agency/company account available? buyers who hire firms?; personal → individual ranking signals)? Uses the dossier's Account types line; `unknown` scores 2 with "verify" as the reason.
   - **Cost to enter** — fees, bid currency, paid tiers, review/approval wait.
3. Recommend **2–3 platform profiles to start** (registry § Cold start: concentrate) as `<platform> × <profile-id>` pairs, in order. Others are `later` or `skip` with one-line reasons. Language or market requirements outside the profile (e.g. FR for Malt France) are named as gaps, never assumed.
4. Write `.work.bidder/plans/plan_presence.md` (clarity contract, Status `In review`). Its `## Next action` is the first `write`.
5. The ranking advises; the operator decides. Record the operator's choice in the plan when stated.

### write — build a platform profile

`@bidder-presence write <platform> [<personal | business | profile-id>]`

Load the core PROFILE.md, the platform dossier, the playbook, and `.work.bidder/reference/PLATFORM_NOTES.md`. Write `profiles/platforms/<platform>/<profile-id>/`:

| File | Content |
|------|---------|
| `PLATFORM_PROFILE.md` | Entry file per the standard: platform + motions, core profile path + Kind, **Source audit** (the core profile's Certified date), account type, state, file list, 2–4 lines of positioning for this platform (the niche the dossier says ranks and converts). |
| `profile-copy.md` | Every field the dossier's § Platform profile & listings names, in the order the platform shows them, paste-ready: headline/title, overview/about (first lines = the client's outcome + strongest proof point; the search-preview cut marked), rate (point inside the band; net of fee ≥ floor, arithmetic shown), skills/tags ordered by evidenced strength, languages, portfolio items (one per **publishable** proof point: title + 2–3 lines + evidence path), plus any specialized/secondary profile the platform offers (e.g. Upwork specialized profiles) when the core profile has a distinct evidenced niche. Character counts next to each field with the limit; `estimated` limits flagged. Business kind: the company voice and the core profile's public-name rule. |
| `listings.md` | Only on platforms with a `listing` motion. One listing per **evidenced capability cluster**: title, category/tags, package tiers (deliverables · delivery days · revisions · price from the band), extras, requirements (what the buyer provides), **not included** list (scope shield), FAQ, gallery brief (what each image must show — synthetic data only when the core profile says so). A cluster without evidence gets no listing. |
| `setup-checklist.md` | Account work only the operator can do: account type choice (verification first when `unknown`), identity/payment verification, membership/tier and its cost (`estimated`), photo/logo, availability, notification and search alerts per the dossier's § Search & discovery, the cold-start plan (first 1–3 small scopes). Each item a checkbox. |
| `operating-guide.md` | The seven sections the standard requires (go-live → finding work → weekly rhythm → per opportunity → after sending → after the win → measure), written for **this profile on this platform**: saved-search keywords from its capabilities, the net-of-fee floor for this platform, its bid currency and budget, the proposal/quote shape, follow-up rules, red flags, and the exact `bidder-*` command at every step. |
| `claims-map.md` | Every claim in `profile-copy.md` and `listings.md` → `profiles/<id>/PROFILE.md:L<n>`. Rows `evidenced` or `assumption`; assumptions never appear in public copy as facts. |

Then:

1. **Optimize** against the dossier's **Ranking & conversion signals**: put the terms clients search into the headline, first lines, and skills; complete every field that affects ranking; choose the niche over breadth (T23). Each optimization cites the dossier line it follows.
2. **Voice pass** against the core profile's voice section; write in the platform's market language when the dossier requires it and the profile lists it as native — otherwise flag a language gap.
3. **Audit** — the standard's 10-check table; fix and re-run; a third fail on the same check stops with the finding surfaced.
4. **Index row** in `profiles/platforms/README.md`: State `drafted`, Sync `current`, Kind, Folder, Source audit, Updated.
5. Report the paths, the audit result, and the next step (the operator works `setup-checklist.md`, pastes `profile-copy.md`, then runs `live`).

An existing folder is never silently overwritten: `write` on an existing platform profile runs `sync`.

### sync — rebuild after the core profile changed

`@bidder-presence sync [<platform> [<profile-id>]]` — no arguments: every row with Sync `stale`.

1. Re-derive each file from the current core profile and dossier (same rules as `write`).
2. Show what changed per field (old → new) — for a `live` profile this is the operator's **paste list**; operator-made edits in the folder are kept unless they break an audit check, which is reported.
3. Re-run the audit; set Source audit to the core profile's current Certified date, Sync `current`, Updated today. State is unchanged (`live` stays `live`: the operator pastes the changes).

### review — audit a draft or a live profile

`@bidder-presence review <platform> [<profile-id>] [- <pasted live profile text or screenshot>]`

Run the standard's audit on the folder, or on the operator's pasted live profile (stored in `profiles/platforms/<platform>/<profile-id>/source/` as received). Report `[PASS]/[FAIL]` per check with `path:L<n>` evidence, plus the top 3 ranking improvements the dossier supports. Fixes to a live profile are proposals under `**Needs your approval:**`.

### live — record publication

`@bidder-presence live <platform> [<profile-id>] - <public profile URL>`

Operator-stated only: the operator says it is published. Set State `live`, the URL and the date in the index and in `PLATFORM_PROFILE.md`. Propose (don't apply) adding the URL to the core profile's § Platform assets via `@bidder-profile update`.

### status

Read-only: the index with State and Sync recomputed (Sync `stale` when the core profile's Certified date differs from Source audit), drafts older than 14 days not marked `live`, platforms recommended in `plan_presence.md` with no platform profile yet.

---

## Hard rules

- Build only from certified core profiles; public copy claims nothing the core profile doesn't evidence, and uses only items it marks publishable.
- One platform profile = one platform × one core profile; never merge a personal and a business profile into one account's copy.
- Never publish, post, or log in: the operator copies the package into the platform.
- Rates and package prices come from the band; never undercut the floor to "get the first review" — scope smaller instead (registry § Cold start).
- Never write fake reviews, testimonials, badges, or request review swaps; never advise breaking a platform's terms (off-platform payment, multiple accounts where the platform forbids them, review manipulation).

## Anti-patterns

- A headline that describes the operator ("Experienced full-stack developer") instead of a client outcome.
- Ten half-filled platforms instead of two complete ones.
- Fiverr gigs or Hourlies for capabilities with no evidence.
- Copying the same overview to every platform regardless of its motion, market language, or field limits.
- Presenting a business as an agency account on a platform whose dossier doesn't confirm one.
- Marking `live` without an operator statement.
