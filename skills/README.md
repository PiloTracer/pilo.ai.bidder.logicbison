# Skills

Every skill is `skills/<id>/skill.md` with YAML frontmatter. Prefix: `bidder-`.

| Skill | Modes | Gate enforced in I0 |
|-------|-------|---------------------|
| `bidder-session` | start · status · context · close · commit · add | none |
| `bidder-bootstrap` | init · status | none |
| `bidder-deploy-basic` | deploy (default) · update · status · `--no-merge` | none |
| `bidder-profile` | create · update · list · audit · migrate · status | none (audit *promotes* `profiles-ready`) |
| `bidder-presence` | plan · write · research · setup · sync · review · live · status | `profiles-ready` (plan/write/research/sync/review) |
| `bidder-intake` | ingest · list · status | none |
| `bidder-match` | score · decide · status | `profiles-ready` (score/decide) |
| `bidder-offer` | write · review · revise · followup · interview · status | `profiles-ready` + stage ≥ `qualified` (write) |
| `bidder-review` | weekly · monthly · status | ≥1 tracked row beyond `captured` |
| `bidder-pipeline` | run · continue · triage · today · sent · status | none of its own — each step runs the invoked skill's I0 (intake ungated; match/offer gated) |
| `bidder-director` | route (free-form) · list | routes; verifies gates before handing off |

## Conventions (binding)

- Every skill.md carries the **operator handoff contract** reference and closes operator-facing reports in Form A or Form B (see `skills/SKILL_DEPENDENCIES.md`).
- Every doc-generating skill references the **document clarity contract**.
- Gated skills self-verify `gates.md` and `opportunities/tracker.md` in their own I0 pre-check; `bidder-director` checks too, but neither layer is the only one.
- Blocked output shape:

```text
BLOCKED (prerequisite): <gate or stage description>
  Required state: <state>
  Current state: <what was found>
  To proceed: <command to run next>
```
