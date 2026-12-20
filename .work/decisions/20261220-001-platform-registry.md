# ADR 001 - Platform registry: 10 platforms, talent-matching boards excluded

**Status:** Decided · 2026-12-20  
**Needs:** nothing  
**Owner:** Operator  
**Supersedes:** -

**Brownfield synthesis 2026-12-20:** recorded from decisions already stated in `concepts/platform-adaptation/README.md` § Registry and `CHANGELOG.md` v0.2.0.

## Context

Bidder OS guides offers and presence per platform, so every supported platform needs a maintained dossier. Supporting too many dilutes expertise; supporting platforms where work is not won through a profile and an offer misleads the operator.

## Decision

We will support exactly ten platforms — Upwork, Freelancer, Fiverr, Malt, PeoplePerHour, Workana, Guru, Contra, Truelancer, Twine — plus `generic` for anything else. Fiverr and Malt were added on 2026-12-20 (Fiverr as a `listing`/`inbound` platform, reversing its earlier exclusion). Toptal, Turing, Andela, Remote OK and Wellfound stay excluded as talent-matching or recruitment platforms. A platform is added or removed only by a new owner decision.

## Consequences

**Positive:**

- Each dossier can be kept expert-grade; `framework-verify.sh` enforces one dossier and the canonical slug list per platform.

**Negative:**

- An operator using an excluded platform gets `generic` guidance only.

## Alternatives

- Open-ended registry — rejected: expertise would not be maintainable.
- Include talent-matching platforms — rejected: the operator does not win work there through a profile and an offer.

## References

`concepts/platform-adaptation/README.md` § Registry · `CHANGELOG.md` v0.2.0 · `.cursorrules` § Platform expertise
