# Platform Profile Standard

Binding schema for **platform profiles**: the public profile (and listings) the operator runs on one freelance platform, derived from one certified **core profile**. `@bidder-presence` writes them; `@bidder-match` and `@bidder-offer` read their state; `@bidder-review status` reconciles them.

Core profiles are defined by `20261220-PROFILE-STANDARD.md`. This standard covers only what is built on top of them.

## Where they live (binding)

Platform profiles live **in the operator's project** (the thin client), never in the Bidder OS source:

```text
<project>/profiles/
├── README.md                              core profile index (Kind column: personal | business)
├── <profile-id>/PROFILE.md + evidence/    core profiles — the source of every claim
└── platforms/
    ├── README.md                          platform profile index (presence ledger)
    └── <platform>/<profile-id>/           one platform profile = one platform × one core profile
        ├── PLATFORM_PROFILE.md            entry file: what this is, state, source, account type, files
        ├── profile-copy.md                paste-ready fields, in the platform's order, with limits
        ├── listings.md                    only on platforms with a `listing` motion
        ├── setup-checklist.md             account work the operator does on the platform
        ├── operating-guide.md             how to run this profile on this platform, step by step
        ├── claims-map.md                  every public claim → core PROFILE.md evidence
        └── source/                        operator-supplied snapshots of the live profile (review input)
```

- `<platform>` is a registry slug other than `generic` (`concepts/platform-adaptation/README.md`).
- `<profile-id>` is the core profile it derives from. "A business profile for Upwork" resolves to the certified core profile with `Kind: business` → `profiles/platforms/upwork/<that-id>/`.
- `bootstrap.sh` creates `profiles/README.md` and `profiles/platforms/README.md`; `@bidder-profile create` creates `profiles/<id>/`; `@bidder-presence write` creates `profiles/platforms/<platform>/<id>/`. No other writer.

## Derivation rules (binding)

1. **One source.** A platform profile derives from exactly one **Certified** core profile. It never mixes two core profiles; a personal and a business presence on the same platform are two platform profiles.
2. **No new claims.** Public copy claims nothing the core profile doesn't evidence. Every claim has a `claims-map.md` row citing `profiles/<id>/PROFILE.md:L<n>`; `assumption` rows never appear in public copy as facts.
3. **Kind decides the voice of the account.** `personal` → first person, one named individual, individual account. `business` → the studio/company voice and the core profile's public-name rule (often: the business is presented, one accountable person is named). The account type the platform offers for each kind comes from the dossier's § Platform profile & listings **Account types** line; when it says `unknown`, the setup checklist's first item is to verify it at the platform's docs URL — never assume a business/agency account exists.
4. **Pricing from the band.** Public rates and package prices sit inside the core profile's pricing-posture band; the price **net of the platform's fee** clears the walk-away floor (arithmetic shown). A marketplace display rate is recorded as display, not billing, when the core profile says so.
5. **Platform-native.** Field order, field limits, language, and tone follow the dossier; dated `.work.bidder/reference/PLATFORM_NOTES.md` entries override it. Limits tagged `estimated` are flagged for the operator to confirm.
6. **Evidence-led portfolio.** One portfolio item per proof point the core profile marks publishable; items held back by the core profile stay out.

## `PLATFORM_PROFILE.md` (entry file)

```text
# Platform profile: <platform> / <profile-id> — <headline as published or drafted>
Status: Draft | In review | Approved (<date>)
Needs: <what the operator must do or decide>, or none

| Field | Value |
|-------|-------|
| Platform | <slug> — motions: <bid / inbound / listing> |
| Core profile | `profiles/<profile-id>/PROFILE.md` — Kind: <personal | business> |
| Source audit | <the core profile's Certified date this was built from> |
| Account type | <from the dossier, or `unknown — verify at <docs URL>`> |
| State | drafted | live (<public URL>) |
| Files | profile-copy.md · listings.md (if any) · setup-checklist.md · operating-guide.md · claims-map.md |

## Positioning on this platform
<2–4 lines: who this profile serves here and why this platform; the niche the dossier says ranks>

## Next action
<one command>
```

## `operating-guide.md` (how to run this profile on this platform)

Guides the operator through the whole bidding cycle on this platform, from this profile's point of view. Sections, in order, each tied to the dossier and the playbook (`concepts/winning-playbook/README.md`):

1. **Go-live** — the unchecked `setup-checklist.md` items that block publishing; then `@bidder-presence live <platform> <profile-id> - <url>`.
2. **Finding work** — the dossier's § Search & discovery turned into this profile's saved searches, filters, and alerts (keywords from the core capabilities; budget filter at the net-of-fee floor); inbound channels to watch (invites, briefs, quote requests, messages).
3. **Weekly rhythm** — how often to check, a bid budget (connects/credits/bids, `estimated` cost from the dossier), response-time target (T14), and the cold-start plan (T25) while the account has no reviews.
4. **Per opportunity** — the exact command chain on this platform: `@bidder-intake ingest - <post>` → `@bidder-match score <opp-id>` → `@bidder-match decide …` → `@bidder-offer write <opp-id>` → `@bidder-offer review <opp-id>` → operator submits → tracker `submitted`; what the platform's proposal/quote form expects (dossier § Bidding & proposal grammar).
5. **After sending** — follow-up rule on this platform (T13, dossier), interview/call flow (`@bidder-offer interview`), contract and milestone handling, the platform's payment protection and its red flags.
6. **After the win** — deliver, ask for the review (T19), turn the work into evidence (`@bidder-profile update <profile-id> - <delivery>`), then `@bidder-presence sync <platform> <profile-id>` so the public profile shows it.
7. **Measure** — which tracker numbers matter here (reply / interview / close rates, inbound volume) and when `@bidder-review weekly` will call them noise.

Every step names a command or a concrete operator action. Volatile facts keep their `estimated` tag.

## Platform profile index (`profiles/platforms/README.md`)

```text
| Platform | Profile id | Kind | State | Sync | Folder | Public URL | Source audit | Updated |
```

- **State** (exact): `drafted` (written by `@bidder-presence write`/`sync`), `live` (written by `@bidder-presence live`, operator-stated).
- **Sync** (exact): `current` when `Source audit` equals the core profile's current Certified date; `stale` otherwise. `@bidder-review status` and `@bidder-presence status` recompute it; `@bidder-presence sync` brings it back to `current`.
- A platform absent from the index has no presence. `@bidder-match` and `@bidder-offer` **warn** (never block) when the opportunity's platform has no `live` row for the profile they use.

## Audit checklist (`@bidder-presence write` / `sync` / `review`)

1. Every public claim has an `evidenced` row in `claims-map.md`; no invented clients, metrics, reviews, certifications, or badges.
2. Rates and package prices inside the posture band; net of the platform fee ≥ floor (arithmetic shown).
3. Headline and opening lines name a client outcome, not a self-description.
4. Every field the dossier lists is present; known limits respected; `estimated` limits flagged.
5. Listings (if any) carry requirements + not-included lists.
6. Voice rules respected; banned phrases absent; AI-artifact scan run and findings reported.
7. Language matches the market, or the gap is flagged.
8. No client PII unless the core profile cleared it.
9. Kind and account type consistent with derivation rule 3; `PLATFORM_PROFILE.md` names its core profile and source audit date.
10. `operating-guide.md` covers all seven sections, each with a command or operator action.

Any fail → fix and re-run; a third fail on the same check stops with the finding surfaced to the operator.

## Legacy layout

Projects bootstrapped before this standard keep profiles in `.work.bidder/profiles/` and presence packages in `.work.bidder/platforms/`. Skills that find that layout stop with `legacy profile layout — run @bidder-profile migrate` instead of reading or writing it.
