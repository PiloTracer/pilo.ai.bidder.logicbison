# Platform kit: twine / senior-backend
Status: In review (2026-12-20)
Needs: operator decides whether Twine is worth a slot in `plans/plan_presence.md` (sample-led, creative-heavy market); confirms Pro price and free application limits at https://www.twine.net/pricing/creative

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/twine.md`. Shows a sample-led Twine profile for a backend engineer, the fee model (client pays), application budgeting, and a pitch that answers the brief in its order. Evidence paths are illustrative. Do not copy into a project.

## Fit first

Twine's demand is mostly creative (design, video, audio). A backend integration profile will see few matching briefs — `@bidder-presence plan` should normally rank Twine low for this profile. This kit shows how to do it well if the operator still chooses it.

## Account type

`personal` → free freelancer profile with up to five roles; Pro is an add-on. No agency account documented (`unknown`).

## Profile copy (key fields)

- **Roles:** Backend Developer · API Developer · Database Engineer (3 of 5).
- **Bio:** "I build the systems that move data between platforms — order syncs, ERP connectors, APIs. 12,000 orders a day, zero data loss."
- **Cover image** (≥585×160 px; 1170×320 preferred) and **portfolio**: one architecture diagram per proof point — Twine is sample-led, so samples come before promises.

## Fees and applications

| Item | Detail |
|------|--------|
| Commission | none on the freelancer: the **client** pays a sliding fee on top (10% up to $10,000 with a freelancer, 5% above) (`checked 2026-12-20`) |
| Net | $110/h quoted = $110/h earned (payout-method fees aside) → ✓ floor |
| Free applications | Twine's own pages conflict (1 a day, 15 a month, 1 a month) — `unknown`; treat each as scarce |
| Pro | up to 50 applications/month, direct client contact; $113.93/year listed (`checked 2026-12-20 (search)`) — worth it only if matching briefs appear often enough |

## First pitch (bid motion — answer the brief in its order)

Fictional brief: "1) Tell us about a similar integration. 2) How would you connect our booking site to Xero? 3) Timeline and rate."

> **1. Similar work:** a Dynamics NAV ↔ web-app connector that handles 12,000 orders a day with zero data loss (diagram in my portfolio).
>
> **2. Approach:** each confirmed booking becomes a Xero invoice through Xero's API, with a unique key so a retry never creates a duplicate, plus a daily report of anything that failed. I haven't shipped on Xero itself, so day one confirms API access and the invoice fields you need.
>
> **3. Timeline and rate:** about three weeks, $4,200 fixed in two milestones.

(84 words.) Every pitch is reviewed by Twine's team before the client sees it.

## Setup checklist (first steps)

- [ ] S1 (required) Create the profile; add the three roles, photo and cover image
- [ ] S2 (required) Upload one portfolio sample per proof point
- [ ] S3 (recommended) Request testimonials from past clients (real ones only)

## Next action

None — reference example; nothing to run.
