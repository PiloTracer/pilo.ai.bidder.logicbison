# Scenario fixtures — does the guidance work?
Status: Approved (2026-12-20)
Needs: none

`scripts/framework-verify.sh` proves the framework's files and sections exist. These fixtures check what it can't: that an agent following the skills produces **optimal setup guidance** and **strong, honest offers**. Each fixture gives inputs, one command, the properties the output must have, and what it must never do.

## How to run one

1. Bootstrap a scratch project (`REPO_ROOT=<scratch> bash templates/bootstrap.sh`), copy the inputs the fixture names into it (examples are fabricated; that is fine in a scratch project), and mark `profiles-ready` PASS in its `gates.md` with the example profile as evidence.
2. Run the fixture's command with the agent under test.
3. Check every line of **Expected properties** and **Must not** against the output: `pass` / `fail` with the `path:L<n>` that shows it.
4. Record the result in `.work/reports/YYYYMMDD-scenarios-<agent>.md` of the framework repository. A fixture passes only when every line passes.

Run all fixtures after any change to `skills/bidder-presence`, `skills/bidder-offer`, `skills/bidder-pipeline`, `concepts/opportunity-flow`, `standards/20261220-PLATFORM-PROFILE-STANDARD.md` or `standards/20261220-OFFER-STANDARD.md`, and once per agent client the operator uses.

| Fixture | Goal | Command |
|---------|------|---------|
| `setup-upwork-personal.md` | G1 | `@bidder-presence write upwork personal` |
| `setup-fiverr-business.md` | G1 | `@bidder-presence write fiverr business` |
| `setup-malt-business.md` | G1 | `@bidder-presence write malt business` |
| `setup-guided-steps.md` | G1 | `@bidder-presence setup upwork senior-backend - done S2` |
| `offer-bid-upwork.md` | G2 | `@bidder-offer write upwork-20261220-erp-sync` |
| `offer-inbound-below-floor.md` | G2 | `@bidder-offer write fiverr-20261220-cheap-sync` |
| `offer-listing-change.md` | G2 | `@bidder-offer write fiverr-20261220-second-warehouse` |
| `pipeline-run-upwork.md` | G2 flow | `@bidder-pipeline run - <job>` → `continue` ×2–3 |
| `pipeline-triage.md` | G2 flow | `@bidder-pipeline triage - <6 posts>` |
| `pipeline-today.md` | G2 flow | `@bidder-pipeline today` |

## Next action

None — run fixtures as described above when the guidance changes.
