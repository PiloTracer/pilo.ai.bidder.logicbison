# Examples — reference artifacts showing the shape each skill produces
Status: Approved (2026-12-20)
Needs: none

Content here is fabricated-but-plausible. **Examples are not memory** — do not copy them into `.work.bidder/`, and do not cite their evidence paths: they are illustrative and do not resolve.

| File | Shape shown | Produced by |
|------|-------------|-------------|
| `profiles/profile-EXAMPLE.md` | Certified core profile (`Kind: personal`) per `standards/20261220-PROFILE-STANDARD.md` | `@bidder-profile create` → `audit` |
| `platforms/presence-EXAMPLE-upwork.md` | Upwork platform profile copy (`profiles/platforms/upwork/<id>/profile-copy.md`) | `@bidder-presence write upwork personal` |
| `platforms/operating-guide-EXAMPLE-upwork.md` | Upwork operating guide — the seven sections of `standards/20261220-PLATFORM-PROFILE-STANDARD.md` | `@bidder-presence write upwork personal` |
| `opportunities/opp-EXAMPLE-brief.md` | Opportunity brief per `@bidder-intake` output shape | `@bidder-intake ingest` |
| `opportunities/opp-EXAMPLE-fit.md` | Fit sheet with full score arithmetic per `concepts/opportunity-fit/` | `@bidder-match score` |
| `opportunities/opp-EXAMPLE-offer.md` | Full offer package (cover letter, screening, milestones, 3 priced options with net-of-fee floor check, claims map, tactics) | `@bidder-offer write` |

## Next action

None — reference only; nothing to run.
