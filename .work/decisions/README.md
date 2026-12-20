# Architectural Decision Records (ADRs)

Project-specific ADRs. Process: `.ai/skills/plan-foundation/skill.md` P2 · pointer: `.ai/decisions/README.md`.

## Conventions

- **Filename:** `YYYYMMDD-NNN-short-slug.md` (3-digit zero-padded NNN)
- **Status:** `Proposed | Decided | Deferred | Superseded by <ADR id>`
- **Sections:** Context · Decision · Consequences · Alternatives · References
- **Never edit** a `Decided` ADR - supersede with a new file
- Foundation register in `*-04-foundation-architecture.md` §13 must agree; **ADRs win** on conflict

## Index

| ADR | Topic | Status |
|-----|-------|--------|
| [001](20261220-001-platform-registry.md) | Platform registry: 10 platforms, talent-matching boards excluded | Decided |
| [002](20261220-002-profiles-at-project-root.md) | Profiles live at the consumer project root | Decided |
| [003](20261220-003-agent-os-thin-client.md) | Agent OS as a thin client for framework engineering | Decided |

**Template:** `.ai/templates/work/decisions/YYYYMMDD-NNN-slug.md.template`
