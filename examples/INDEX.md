# Examples — reference artifacts showing the shape each skill produces
Status: Approved (2026-12-20)
Needs: none

Content here is fabricated-but-plausible. **Examples are not memory** — do not copy them into `.work.bidder/`, and do not cite their evidence paths: they are illustrative and do not resolve.

| File | Shape shown | Produced by |
|------|-------------|-------------|
| `profiles/profile-EXAMPLE.md` | Certified core profile (`Kind: personal`) per `standards/20261220-PROFILE-STANDARD.md` | `@bidder-profile create` → `audit` |
| `platforms/presence-EXAMPLE-upwork.md` | Upwork platform profile copy (`profiles/platforms/upwork/<id>/profile-copy.md`) | `@bidder-presence write upwork personal` |
| `platforms/operating-guide-EXAMPLE-upwork.md` | Upwork operating guide — the seven sections of `standards/20261220-PLATFORM-PROFILE-STANDARD.md` | `@bidder-presence write upwork personal` |
| `platforms/listing-EXAMPLE-fiverr.md` | Fiverr gig per § Listing standard L1–L10: title formula, three tiers net of fee, extras, requirements, FAQ, gallery brief | `@bidder-presence write fiverr personal` |
| `platforms/research-EXAMPLE-fiverr.md` | Market research from pasted search results: keywords, price bands, gaps, implications | `@bidder-presence research fiverr senior-backend` |
| `platforms/setup-score-EXAMPLE-upwork.md` | Setup score D1–D8 with arithmetic, band, top 3 fixes, and the guided setup checklist | `@bidder-presence review upwork senior-backend` / `setup` |
| `platforms/kit-EXAMPLE-<platform>.md` (8: `freelancer`, `peopleperhour`, `malt`, `workana`, `guru`, `contra`, `truelancer`, `twine`) | One-page platform kit for each platform without a full example: account-type choice, key profile fields, rate arithmetic under that platform's fee model, a listing where the platform sells packages, a first bid/reply in the platform's shape, the first setup steps and platform traps. With the Upwork and Fiverr examples above, every registry platform has a worked example | `@bidder-presence write <platform> <personal\|business>` + first `@bidder-offer write` |
| `opportunities/opp-EXAMPLE-brief.md` | Opportunity brief per `@bidder-intake` output shape | `@bidder-intake ingest` |
| `opportunities/opp-EXAMPLE-organized-text.md` | Organized (labelled) text input with two opportunities, and how each label is read | operator input → `@bidder-pipeline triage` |
| `opportunities/opp-EXAMPLE-fit.md` | Fit sheet with full score arithmetic per `concepts/opportunity-fit/` | `@bidder-match score` |
| `opportunities/opp-EXAMPLE-offer.md` | Full offer package (cover letter, screening, milestones, 3 priced options with net-of-fee floor check, price position, claims map, offer score, tactics) | `@bidder-offer write` |
| `opportunities/opp-EXAMPLE-inbound.md` | `inbound` motion: Upwork invite reply, Fiverr custom offer, Malt quote (Spanish) — price position and offer score | `@bidder-offer write` |
| `opportunities/opp-EXAMPLE-listing-change.md` | `listing` motion: buyer asks to change a published package → priced extra | `@bidder-offer write` |
| `opportunities/opp-EXAMPLE-triage.md` | Triage queue for 6 pasted posts: vetoes, quick-screen signals, ranking, one command per row | `@bidder-pipeline triage` |
| `opportunities/opp-EXAMPLE-today.md` | Today queue: replies → calls → invites → drafts → follow-ups → sourcing, one next step | `@bidder-pipeline today` |
| `opportunities/opp-EXAMPLE-submit.md` | Submit sheet: pre-submit checks and the offer package in Upwork's field order | `@bidder-pipeline run` (step 8) |
| `scenarios/README.md` + 10 fixtures | Scenario fixtures: inputs, command, expected properties and must-nots for setup (Upwork personal, Fiverr business, Malt business, guided steps), offers (bid, inbound below floor, listing change) and the guided flow (run, triage, today) | run by the operator or a reviewing agent |

## Next action

None — reference only; nothing to run.
