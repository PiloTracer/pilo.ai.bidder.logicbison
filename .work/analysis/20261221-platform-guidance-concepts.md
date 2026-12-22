# Platform guidance change — concept review

Status: In review (2026-12-21)  
Needs: review guidance and fixture outcomes before merge.

## Coupling audit summary (MOD-01)

- Boundaries crossed: platform knowledge, platform presence, opportunity pipeline (capture-card inputs), and session wiring (alias correction), measured from `.work/plans/foundation/20261220-04-foundation-architecture.md` §2 and `git diff --stat`.
- New or tighter dependencies: the existing presence skill now consumes the payout section in the platform registry and reviewed dossiers; capture cards and examples mirror those facts. No new imports, network calls or shared storage.
- Shared persistence risks: none introduced; the same skills write the same consumer artifacts and ledgers.
- Coupling score: low (estimated). One framework source distributes the guidance and existing thin clients read it directly.
- Human architectural review: required for the cross-context change; local scope verification covers paths; no merge is performed in this session.

Recommendation: proceed_with_guards. Use structural verifier, self-test, syntax, idempotent bootstrap, scope and behavioral fixtures. Deploy through the existing thin-client source path; no API or data migration.

## AI change risk summary (MOD-06)

- AI-assisted: yes.
- Boundaries crossed: four contexts, as listed above, with documentation and examples outside the shared implementation.
- New cross-boundary deps: existing dossier/registry reference expanded, no executable coupling.
- Test isolation: weak for generated guidance. `bash scripts/framework-verify.sh` and `--self-test` validate structure; fixture test output is recorded separately. A focused check asserted six registry/dossier eligibility, protection and work evidence sections and capture-card wiring.
- Human architectural review: required before merge due cross-context diff.
- Blast radius: wrong country or fee guidance may waste subscription/bid money or create a below-floor offer; wrong alias may invoke the incorrect session bookend. Unknowns are explicit, and paid enrollment or work awaits eligible payout evidence.

Recommendation: merge_with_conditions — review timeout/unrun scenario paths and confirm any outstanding account conditions before real enrollment. No commit or merge requested.

## Prompt architecture audit (MOD-07)

- Prompt construction sites: Markdown instructions in `skills/bidder-presence/skill.md` plus shared registry/dossiers and `concepts/opportunity-flow/README.md` (existing composition); `bidder-session` frontmatter provides native routing.
- Structure score: structured. Profile evidence, project observations, dossier facts, motion and score/claims audits remain their separate existing layers.
- Rule isolation: yes, `.cursorrules` and `standards/` own shared safety, while the dated dossiers own domain details; no changes to safety rules.
- Recency bias utilized: yes, the dossier freshness dates and dated consumer overrides are explicit. Older facts retain original dates or estimates.
- Stage separation: multi, plan → write → setup with operator confirmations, capture → match → offer.
- Post-generation validation: yes, setup audit and fee arithmetic remain in `bidder-presence`; fixture verification exists with measured limits.

Priority: medium. Cross-check dated sources when payout terms or market access change. Treat an unconfirmed route and thin sourcing evidence as unresolved in a plan.

## Next action

Review `.work/reports/20261221-platform-eligibility-review.md` and the session verification evidence before merge.
