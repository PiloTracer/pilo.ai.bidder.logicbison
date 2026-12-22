# Offer package: upwork-20261220-erp-sync
Status: In review (2026-12-20)
Needs: operator approval, then manual submission on Upwork

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md`, `opp-EXAMPLE-brief.md` and `opp-EXAMPLE-fit.md`. In a real project these sections are separate files under `opportunities/<opp-id>/offers/offer-1/`, beside the record `offer.md` (`cover-letter.md`, `screening-answers.md`, `deliverables.md`, `pricing.md`, `questions.md`, `claims-map.md`). Evidence paths are illustrative. Do not copy into `.work.bidder/`.

## cover-letter.md (Upwork, 192 words)

> 5% of orders mismatching every day, and no one sure whether NAV or the web app is right — I've fixed exactly this: a Dynamics NAV ↔ web-app connector that now moves 12k orders a day with zero data loss.
>
> Here's how I'd approach yours:
>
> 1. **Week 1 — mismatch audit (paid, fixed).** Pull a week of orders from both sides, classify every mismatch (missing, duplicated, status drift, customer drift), and agree with you which system wins for each field.
> 2. **Sync layer** for orders, customers and statuses, with idempotent retries so a failed call can't create duplicates.
> 3. **Daily reconciliation report** listing every disagreement and how it was resolved.
> 4. **Alerts** when mismatches cross a threshold you choose.
>
> You get something useful in week 1 even before any sync code exists: the audit tells you where the 5% comes from.
>
> One question that changes the design: when an order exists in the web app but not in NAV, should the sync create it in NAV automatically, or hold it for a person to review?
>
> I've put three scope options in the proposal so you can pick what fits.
>
> — A. Rivera

## screening-answers.md

1. **"How would you handle orders that exist in one system but not the other?"**
   Classify first, act second. Orphans are logged with their source, age and status; orders older than a cut-off go to a review queue instead of being auto-created, because an auto-created order on a stale record is how ERPs get polluted. Which side is authoritative per field is agreed in the week-1 audit. *(Evidence: order-sync and NAV connector proof points.)*
2. **"Have you worked with Dynamics NAV before?"**
   Yes — I built a NAV ↔ web-app connector in 2023 handling 12k orders/day with zero data loss. I'm proficient with NAV integration rather than a NAV developer: I work through its web services/APIs and database, not by modifying NAV's C/AL code. *(Evidence: `evidence/projects/nav-connector.md`; proficiency `proficient`, stated honestly.)*

## deliverables.md

| # | Milestone | Included | Acceptance criteria | Due |
|---|-----------|----------|---------------------|-----|
| 1 | Mismatch audit | 1 week of orders from both systems; mismatch classes; field-authority table | Report reviewed with the client; authority table signed off | Week 1 |
| 2 | Sync layer | Orders, customers, statuses; idempotent retries; logging | 7 days in staging with < 0.1% unexplained mismatches | Week 4 |
| 3 | Reconciliation + alerts | Daily report; threshold alerts to email/Slack | Report delivered 5 days running; test alert fires | Week 5 |

**Out of scope:** changes to NAV's C/AL code; storefront UI changes; product/inventory sync; historic data clean-up beyond the audited week; hosting costs.

## pricing.md (fixed price, Upwork milestones)

Band for fixed-scope builds: $4,000–$9,000. Floor $85/h. Fee: Upwork shows 0–15% per contract — checked below at 10% (typical) and 15% (worst case).

| Option | Scope | Price | Est. hours | Gross $/h | Net $/h at 10% | Net $/h at 15% | ≥ $85 floor |
|--------|-------|-------|-----------|-----------|----------------|----------------|-------------|
| Core | Milestones 1–2, orders only | $4,600 | 45 | 102.2 | 92.0 | 86.9 | yes |
| **Recommended** | Milestones 1–3 as above | **$6,800** | 60 | 113.3 | 102.0 | 96.3 | yes |
| Extended | + customer de-duplication, 30 days of post-launch support | $8,900 | 85 | 104.7 | 94.2 | 89.0 | yes |

Recommended milestone split: M1 $1,200 · M2 $3,900 · M3 $1,700 = $6,800. All prices are inside the band; none is derived from a client budget (the budget is `unknown`).

### Price position

No market band — priced from posture only. Upwork shows proposal counts, not competing prices, and no `research/` file exists for `profiles/platforms/upwork/senior-backend/` yet. Next improvement: `@bidder-presence research upwork senior-backend - <pasted search results>`.

## questions.md

1. When an order exists only in the web app, auto-create in NAV or hold for review?
2. Which NAV interface is available to us: web services (SOAP/OData) or direct SQL read access?
3. Where should alerts go: email, Slack, or both?

## claims-map.md

| Claim in client-facing text | Evidence | Tag |
|-----------------------------|----------|-----|
| NAV ↔ web-app connector, 12k orders/day, zero data loss | PROFILE § Proof points (2023) → `evidence/projects/nav-connector.md` | evidenced |
| Idempotent retries / sync design | Capability "Event-driven sync & reconciliation" (expert) → `evidence/projects/order-sync.md` | evidenced |
| Proficient (not a NAV developer) | Capability "ERP connectors" (proficient) | evidenced |
| Alerts on thresholds | Not separately evidenced in the profile | assumption — phrased as a deliverable with an acceptance test, never as past experience |
| "Week-1 audit tells you where the 5% comes from" | Approach, not a past result | assumption — phrased as what the audit will produce |

### Coherence audit

1 ✓ claims mapped · 2 ✓ prices in band, net ≥ floor at 10% and 15% · 3 ✓ out-of-scope list · 4 ✓ 192 words (Upwork 150–400) · 5 ✓ both screening questions quoted and answered · 6 ✓ opener mirrors the client's 5% and "which system is right" · 7 ✓ AI-artifact scan: no generic opener, no banned phrases; one hedge removed · 8 ✓ no PII · 9 ✓ specificity: NAV, 5%, three deliverables named · 10 ✓ opener = problem + matching proof; tactics and patterns listed · 11 ✓ price position stated (no market band).

### Offer score

| # | Dimension | Weight | Points | Reason |
|---|-----------|--------|--------|--------|
| O1 | Opening | 15 | 5 | the client's 5% and "which system is right" + the NAV connector result |
| O2 | Specificity | 15 | 5 | NAV, 5%, the orphan-order question — only this brief |
| O3 | Proof fit | 15 | 5 | same ERP, same problem class, evidenced |
| O4 | Plan & scope | 15 | 4 → 5 | draft had no acceptance test for alerts; added to `deliverables.md` (weakest-first fix) |
| O5 | Price & options | 10 | 4 | three options + paid first milestone; no market band to position against |
| O6 | Questions & next step | 10 | 5 | one design question in the letter, three in `questions.md` |
| O7 | Platform fit | 10 | 5 | 192 words, screening verbatim |
| O8 | Voice | 10 | 5 | voice rules; scan: one hedge removed |

Draft = 15 + 15 + 15 + 12 + 8 + 10 + 10 + 10 = 95 · Final = 15 + 15 + 15 + 15 + 8 + 10 + 10 + 10 = **98 / 100 — `send`**.

### Tactics used

T5 T6 T7 T8 T9 T10 T11

### Patterns used

none — no pattern library entries yet

## Next action

Operator reviews, then submits on Upwork and records it with `@bidder-pipeline sent`.
