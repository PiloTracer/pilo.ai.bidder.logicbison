# Profile model

## Why profiles partition work

One operator rarely has one coherent market identity: a senior backend operator and a technical writer are different buyers, at different prices, with different proofs. Forcing one mega-profile makes every offer a compromise. Profiles partition the operator's work by **domain or seniority**, and every bid names exactly one.

Good profile boundaries:
- Different domains (backend vs data vs writing) → separate profiles.
- Same domain, different seniority/price band (staff-level vs freelance-quick-jobs) → separate profiles.
- Same domain, same band → one profile; do not split for variety.

A profile is only as strong as its weakest section: an unevidenced capability is a liability in a bid, an empty pricing posture means offers get priced by guesswork, and a missing voice section means every offer sounds like everyone else.

## Capability taxonomy

Proficiency ladder (binding in `20261220-PROFILE-STANDARD.md`):

| Level | Meaning | Match weight |
|-------|---------|--------------|
| `expert` | multiple dated, evidenced outcomes | full |
| `proficient` | at least one evidenced outcome, current practice | full |
| `emerging` | real but early exposure; one evidence artifact | half |
| (no row) | not claimed | zero |

Evidence tiers, strongest first: shipped artifact (repo/commit) → dated outcome with metrics → client-visible work (portfolio, deck) → testimonial → self-report (weakest; tag `assumption`).

## Freshness

- Profiles decay: projects end, skills shift. `@bidder-profile update` marks materially changed profiles `Stale`; certification survives until the next audit, demotion happens only on audit failure.
- Review feedback (`@bidder-review weekly/monthly`) is the main freshness signal: wins and losses reveal which capabilities are market-real and which are paper.
