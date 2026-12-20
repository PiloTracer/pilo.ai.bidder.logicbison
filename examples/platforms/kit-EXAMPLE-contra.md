# Platform kit: contra / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the free-plan client fees and Contra Pro price at https://contra.com/commission-free

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/contra.md`. Shows a portfolio-first Contra profile, a case study, a Service, commission-free arithmetic and an inbound reply. Evidence paths are illustrative. Do not copy into a project.

## Account type

`personal` → independent profile (the core of Contra). A studio profile for a business is common practice but its mechanics are `estimated`; verify at help.contra.com first.

## Profile copy (key fields)

- **Headline:** `I build order syncs your operations team can trust`
- **Bio:** "Backend engineer for store ↔ ERP integrations. Retries that never duplicate, reports that show every mismatch."
- **Rate:** "Projects from $4,000" (posture band) · hourly consult $110.
- **Custom URL:** claim it and share it — off-platform sharing is a primary discovery channel here.

## Case study (the conversion engine)

**"12,000 orders a day, zero data loss: a Dynamics NAV ↔ web-app connector"**
- Problem: orders created in the web app didn't always reach the ERP, and nobody knew which side was right.
- What I built: an event-driven connector with idempotent writes, a retry queue and a daily reconciliation report.
- Result (`measured`): 12,000 orders a day, zero data loss since go-live.
- Media: an architecture diagram (no client names, logos or screenshots — the profile allows clients by type only).

## Service (listing motion)

"Order-sync audit" · $1,200 · 5 days · one store ↔ ERP flow: every mismatch with its cause, a fix plan with an estimate. Not included: the fixes, ERP customisation.

## Arithmetic

| Item | Arithmetic | Floor $85/h |
|------|------------|-------------|
| Service | $1,200, no freelancer commission → $1,200 ÷ 10 h = $120/h (payout-method fees aside) | ✓ |
| Hourly | $110/h net of commission | ✓ |

On the free plan the **client** pays a per-payment fee (~$15–$29 reported); Contra Pro (reported $29/month or $199/year) waives it (`estimated`). Pro is worth it only if fee waivers and job access win more than its price.

## First reply (inbound motion)

> Hi Dana, thanks for reaching out about the Shopify–NetSuite order sync. Missing orders between a store and an ERP are usually a retry or mapping problem, and I've fixed that pattern before: my connector moves 12,000 orders a day with zero data loss (case study on my profile). NetSuite is new to me, so I'd confirm its API access first.
>
> Would a 5-day audit ($1,200) be a useful first step? It tells you what's broken and what the fix costs.
>
> How many orders a day go through the sync?

(89 words — a message, not a proposal.) A follow-up after a few quiet days is normal on Contra.

## Setup checklist (first steps)

- [ ] S1 (required) Create the independent profile; claim the custom URL
- [ ] S2 (required) Publish the case study above plus one per publishable proof point
- [ ] S3 (required) Publish the audit Service
- [ ] S4 (recommended) Set Work Preferences so matching searches find you; request real client recommendations

## Next action

None — reference example; nothing to run.
