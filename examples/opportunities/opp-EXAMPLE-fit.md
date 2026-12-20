# Fit sheet: upwork-20261220-erp-sync
Status: In review (2026-12-20)
Needs: operator decision — bid or pass

> Reference example — scores and client data fabricated but plausible; the arithmetic is real. Do not copy into `.work.bidder/`.

## Vetoes (checked first)

- Rate floor: OK — the post states no hourly rate; a fixed budget would be priced from the posture band, and the $85/h floor is not breached.
- Declined domains: OK — no native mobile, no unpaid contest, no healthcare data.
- Concurrency cap: OK — 1 active engagement of a cap of 2.

No veto. Proceed to scoring.

## Scores

| Factor | Weight | Score (0–100) | Weighted |
|--------|--------|---------------|----------|
| Capability match | 35% | 85 | 29.75 |
| Evidence strength | 20% | 90 | 18.00 |
| Budget/timeline fit | 20% | 70 | 14.00 |
| Competition intensity | 15% | 85 | 12.75 |
| Client quality | 10% | 80 | 8.00 |
| **Total** | 100% | — | **82.50** |

Weights sum to 100% (35+20+20+15+10). Weighted sum: 29.75 + 18.00 + 14.00 + 12.75 + 8.00 = **82.50**.

Score notes:

- Capability 85: sync/reconciliation is `expert`; Node.js and ERP connectors are `proficient`; no deliverable lands on an `emerging` row.
- Evidence 90: the 2023 NAV↔web-app connector proof point covers the actual deliverable (`measured`).
- Budget/timeline 70: budget and timeline are `unknown` → partial credit only.
- Competition 85: moderate bid count; payment verified (`estimated`).
- Client quality 80: hire history 7 of 9; payment verified (`estimated`).

## Decision band

82.50 ≥ 70 → **bid** (advisory band; the operator overrides).

## Recommendation

- Profile: `senior-backend`. Mode: `literal`.
  - Alerting is not separately evidenced in the profile — tag it `assumption` in the claims map and phrase it as a deliverable with an acceptance test, not as past experience.
- Pricing: from the posture band $4,000–$9,000 (fixed-scope build, milestone breakdown) — never from the client's budget, which is `unknown`.
- Risks:
  1. Budget `unknown` — price from the posture band; do not anchor to any client ceiling.
  2. Screening question 2 (Dynamics NAV experience): the profile evidences `proficient` ERP connectors, not deep certified experience — answer honestly in the proposal.

## Next action

`@bidder-match decide upwork-20261220-erp-sync - bid`
