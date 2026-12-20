# Listing change: fiverr-20261220-second-warehouse
Status: In review (2026-12-20)
Needs: operator approval, then sending the reply and the custom extra on Fiverr

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `examples/platforms/listing-EXAMPLE-fiverr.md`. Shows the `listing` motion of `skills/bidder-offer/skill.md` § write: a buyer asks to change a published package. Do not copy into a project.

**Buyer's message (excerpt):** "I ordered your Standard package. Can you also sync our second warehouse? Same ERP. Can it be included?"

## cover-letter.md (reply, 64 words)

> Yes — a second warehouse is a common addition and the sync is built to handle it. It isn't part of Standard (one warehouse), so I've added it as an extra: same deliverables for warehouse two, plus a test run with both warehouses' stock. It adds 3 days to delivery.
>
> Are both warehouses in the same Business Central company?

## pricing.md

| Item | Price | Net of ~20% fee | Floor check |
|------|-------|-----------------|-------------|
| Extra: additional warehouse (published extra) | $900 | $720 | ~8 h → $90/h ≥ $85 ✓ |

**Price position:** within — the published extra (`listings.md` Listing 1, Extras). Never a discount on the listed package; the Standard order stays as bought.

## deliverables.md (excerpt)

- Included: warehouse-two stock and order mapping, joint test run, runbook update.
- Not included: a second ERP company, warehouse-specific pricing rules.

## claims-map.md (excerpt)

| Claim | Evidence | Tag |
|-------|----------|-----|
| "the sync is built to handle it" | `profiles/senior-backend/PROFILE.md:L19` (event-driven sync) | evidenced |

## Offer score

O1 4 · O2 5 · O3 4 · O4 5 · O5 5 · O6 5 · O7 5 · O8 5 → 12 + 15 + 12 + 15 + 10 + 10 + 10 + 10 = **94 / 100 — `send`**.

## Tactics used

T5 T11

## Patterns used

none

## Next action

None — reference only; nothing to run.
