# Platform profile copy: upwork / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms field limits tagged `estimated`, then pastes into Upwork

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md`. Evidence paths are illustrative and do not resolve. Shows the shape of `profiles/platforms/upwork/senior-backend/profile-copy.md` written by `@bidder-presence write upwork personal`. Do not copy into a project.

## Title (specialized profile)

ERP & Order-Sync Integrations | Python/Node APIs That Keep Your Data Consistent

## Overview

First ~2 lines (search preview):

> Orders out of sync between your ERP and your store? I build the sync layer, the reconciliation report, and the alerts — so you know which system is right.

Body:

> What I've shipped: a Dynamics NAV ↔ web-app connector handling 12k orders/day with zero data loss; a 40% cut in order-sync latency for a 3PL; a zero-downtime migration of 140M PostgreSQL rows.
>
> Here's how I usually work: one week to map the data and agree on what "correct" means, then the sync in milestones you can test against real orders.
>
> Not a fit: native mobile apps, healthcare data.

## Rate

$95/h — inside the hourly band $85–$120/h. Net after a 10% fee (assumed for the check; Upwork shows the real 0–15% fee per contract) = $85.50 ≥ $85 floor. At a 15% fee the net is $80.75 < floor → for those contracts bid ≥ $100/h.

## Skills (ordered by evidenced strength)

API integration · Data synchronization · PostgreSQL · Python · FastAPI · Django · ERP integration · Microsoft Dynamics NAV · Node.js · TypeScript · Docker · GitHub Actions

## Portfolio items

| # | Title | Description (2–3 lines) | Evidence |
|---|-------|-------------------------|----------|
| 1 | NAV ↔ storefront order sync | Two-way order/customer/status sync, 12k orders/day, zero data loss; daily mismatch report. | `evidence/projects/nav-connector.md` (illustrative) |
| 2 | 3PL order-sync latency | Event-driven rework cut sync latency 40%. | `evidence/projects/order-sync.md` (illustrative) |
| 3 | 140M-row Postgres migration | Zero-downtime migration with dual writes and verification. | `evidence/projects/pg-migration.md` (illustrative) |

## Claims check

Every line above maps to a row in `claims-map.md` (`evidenced`). The `emerging` capability (ML data pipelines) is deliberately left out of public copy.

## Next action

Paste into Upwork, then run `@bidder-presence live upwork senior-backend - <profile URL>`.
