# Operating guide: upwork / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the saved-search keywords and the weekly Connects budget

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` (Kind: personal) and `concepts/platform-adaptation/platforms/upwork.md`. Shows the shape of `profiles/platforms/upwork/senior-backend/operating-guide.md` written by `@bidder-presence write upwork personal`. Facts tagged `estimated` stay tagged. Do not copy into a project.

## 1. Go-live

1. Finish `setup-checklist.md` items 1–6 (identity verification, payment method, photo, availability, two specialized profiles, notifications) — the profile ranks poorly until it is complete and verified (dossier § Platform profile & listings).
2. Paste `profile-copy.md` field by field; check the title and first two overview lines in the search-card preview.
3. Record it: `@bidder-presence live upwork senior-backend - https://www.upwork.com/freelancers/<handle>`.

## 2. Finding work

| Saved search | Keywords (from capabilities) | Filters |
|--------------|------------------------------|---------|
| `erp-sync` | "Dynamics NAV" OR "Business Central" OR "ERP integration" OR "order sync" | payment verified · client spend > $1k · proposals < 10 · fixed ≥ $4,000 or hourly |
| `api-integration` | "API integration" "FastAPI" "data synchronization" "reconciliation" | payment verified · expert level · proposals < 10 |
| `postgres` | "PostgreSQL migration" "zero downtime" "database migration" | payment verified · posted < 24 h |

- Alerts on for all three (mobile push) — the first hours of a post matter (playbook T1).
- **Invites first** (T2): answer every invite the same working day, even with a pass.
- Floor on this platform: $85/h net. At Upwork's variable fee (0–15% per contract, shown before you bid), the gross hourly rate that always clears it is **$100/h** ($100 × 0.85 = $85). Fixed bids: check `pricing.md` net-of-fee arithmetic per job.

## 3. Weekly rhythm

| When | What |
|------|------|
| Daily, 09:00 and 15:00 | Check alerts and invites; capture anything worth a look: `@bidder-intake ingest - <post>` |
| Same day | Score what was captured: `@bidder-match score <opp-id>` |
| Weekly budget | 60 Connects (profile § Platform assets) ≈ 4–10 bids at 6–16 Connects each (60 ÷ 16 = 3.75; 60 ÷ 6 = 10) (`estimated`) — spend only on scores ≥ 70 or honest bridge-bids |
| Replies | Within working hours the same day (T14) |
| Friday | `@bidder-review weekly` |

Cold start (no reviews yet, T25): bid on bounded jobs — audits, sync fixes, a migration plan — priced from the band, not below it. Two reviews in the first month outweigh one large contract.

## 4. Per opportunity

```text
@bidder-intake ingest - <job post, invite or screenshot>
@bidder-match score upwork-<YYYYMMDD>-<slug>
@bidder-match decide upwork-<YYYYMMDD>-<slug> - bid
@bidder-offer write upwork-<YYYYMMDD>-<slug>
@bidder-offer review upwork-<YYYYMMDD>-<slug>
```

Then you submit on Upwork: cover letter (first two lines = the client's problem + the NAV connector result), each screening answer in its own field verbatim, fixed price with milestones from `pricing.md`. Set the tracker row to `submitted` with the date.

## 5. After sending

- **No follow-up on open posts** — Upwork doesn't let you message a client who hasn't replied (`estimated`); don't work around it (T13).
- Client replies → `Response` = `replied`; a call → `@bidder-offer interview <opp-id>` for the prep sheet, then `@bidder-offer interview <opp-id> - <call notes>` for the written scope confirmation (T16).
- Contract: fixed-price with funded milestones only; never start work on an unfunded milestone. A client who asks to pay or talk off Upwork before a contract is a red flag (registry invariant 6).

## 6. After the win

1. Deliver milestone 1 early (T18).
2. At a clean completion, ask once for the review (T19).
3. Add the delivery as evidence: `@bidder-profile update senior-backend - <delivery notes>`, then `@bidder-profile audit`.
4. Refresh the public profile with the new portfolio item: `@bidder-presence sync upwork senior-backend`.

## 7. Measure

`@bidder-review weekly` reports reply, interview and close rates for Upwork from the tracker `Response` column. Below ~5 submitted proposals the rates are noise. Job Success Score appears only after 2+ contracts with 2+ clients within 24 months (`checked 2026-12-20`) — until then reviews and invites are the signal.

## Next action

`@bidder-presence live upwork senior-backend - <profile URL>` once the profile is published.
