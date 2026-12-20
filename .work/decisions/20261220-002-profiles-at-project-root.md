# ADR 002 - Profiles live at the consumer project root

**Status:** Decided · 2026-12-20  
**Needs:** nothing  
**Owner:** Operator  
**Supersedes:** -

**Brownfield synthesis 2026-12-20:** recorded from the operator binding in the first consumer project and the v0.3.0 change.

## Context

Profiles began inside `.work.bidder/profiles/`. The operator moved them to the project root in the first deployment and asked for personal and business core profiles plus one profile per platform.

## Decision

We will keep core profiles at `<project>/profiles/<id>/PROFILE.md` (`Kind: personal | business`) and platform profiles at `<project>/profiles/platforms/<platform>/<id>/`, created in the operator's project by `bootstrap.sh`, `@bidder-profile create` and `@bidder-presence write`. `.work.bidder/` keeps pipeline memory only; the framework repository never holds real profiles.

## Consequences

**Positive:**

- The operator's identity is visible and versionable next to the work; platform profiles are traceable to one core profile.

**Negative:**

- Older projects need `@bidder-profile migrate`.

## Alternatives

- Keep profiles in `.work.bidder/` — rejected by the operator.
- One merged profile per platform across kinds — rejected: personal and business accounts differ per platform.

## References

`standards/20261220-PLATFORM-PROFILE-STANDARD.md` · `standards/20261220-PROFILE-STANDARD.md` § Location · `CHANGELOG.md` v0.3.0
