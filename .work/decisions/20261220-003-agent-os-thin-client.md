# ADR 003 - Agent OS as a thin client for framework engineering

**Status:** Decided · 2026-12-20 (owner: "approve all")  
**Needs:** nothing  
**Owner:** Operator  
**Supersedes:** -

**Brownfield synthesis 2026-12-20:** recorded from `.cursorrules` § Agent OS integration and `.work/analysis/20261220-mod06-agent-os-integration.md`.

## Context

Maintaining Bidder OS needs planning, verification and session discipline that the Agent OS framework already provides.

## Decision

We will use Agent OS skills from `AGENT_OS_SOURCE` for engineering work on Bidder OS, keep engineering memory in `.work/`, and keep Bidder OS domain skills and consumer templates independent of Agent OS at runtime.

## Consequences

**Positive:**

- Planning, touch-scope and blast-radius gates for framework changes.

**Negative:**

- Engineering workflows stop when the Agent OS path is unreachable (`.work/plans/RISK_REGISTRY.md` R4).

## Alternatives

- Vendor Agent OS into this repo — rejected: duplicate maintenance.
- No engineering framework — rejected: ad-hoc changes to a growing framework.

## References

`.cursorrules` § Agent OS integration · `.work/analysis/20261220-mod06-agent-os-integration.md` · `DOCS_TECH_STACK.md`
