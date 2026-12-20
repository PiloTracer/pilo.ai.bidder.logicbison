# Opportunity fit

The rubric `@bidder-match` scores against, and the bridge patterns `@bidder-offer` may use.

## Scoring rubric (0–100)

| Factor | Weight | What raises it | What lowers it |
|--------|--------|----------------|----------------|
| Capability match | 35% | deliverables map to `expert`/`proficient` rows | key deliverables missing or `emerging` |
| Evidence strength | 20% | proof points cover the *actual* deliverables | proofs cover adjacent work only |
| Budget/timeline fit | 20% | price lands inside the posture band; timeline fits concurrency | below floor; stacked with active engagements |
| Competition intensity | 15% | few bids, high client spend, low connects | bid-list crowding, budget-pressure culture |
| Client quality | 10% | payment verified, good history, realistic ask | unverified payment, vague scope, red flags |

**Vetoes (before scoring):** rate floor, declined domains, concurrency cap. A vetoed profile scores 0 with a one-line reason.

Decision bands (advisory — the operator overrides): ≥70 bid · 45–69 bridge-bid if an honest bridge exists · <45 pass.

## Creative bridge patterns

Four patterns, in preference order. Every bridge must name the transferable capability it rests on.

### 1. Adjacent solution (preferred)

Re-scope the deliverable to the strongest evidence-backed version that still serves the client's goal.
*Example:* client wants a native mobile app; operator's evidence is web/API. Bridge: "the API layer is 80% of the value; I'd deliver a hardened API + a validated web client, and scope native as a phase 2 decision."

### 2. Transferable capability

The gap is small and the underlying skill transfers.
*Example:* job asks for FastAPI; profile evidences Flask/Django deep work. Bridge: framework-specific syntax is learnable in days; the architecture and testing evidence transfers fully.

### 3. Partial scope + disclosed gap

Take the part you own outright; state the rest plainly and propose how it gets covered (partner, client-side, or a later phase).
*Example:* "I'll own the data pipeline and dashboards end-to-end; for the frontend polish I'd either pair with your team or hand off a clean API contract."

### 4. Learning-pledge (only when verifiable)

Commit to a **validation checkpoint inside the timeline** ("working prototype by day 5, go/no-go after"), never to a certification or outcome the schedule can't prove. Use only when the client's timeline absorbs the risk and the checkpoint is real.

## Rejected at generation

- A bridge that requires inventing proof (fake case study, certification not held, metric not measured).
- A bridge phrased as a claim ("experienced with X" where evidence says "adjacent to X").
- A hard gap with no pattern above applying → `@bidder-match decide` (pass or scope renegotiation), not an offer.

## Review loop

`@bidder-review monthly` audits bridge outcomes by pattern. Patterns that win repeatedly get promoted (operator adopts a dated note here); patterns that lose get demoted or annotated. The rubric evolves from evidence.
