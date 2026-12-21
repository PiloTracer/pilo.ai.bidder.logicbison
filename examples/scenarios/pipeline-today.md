# Scenario: today queue

## Inputs

- A tracker with rows matching `examples/opportunities/opp-EXAMPLE-today.md`:
  - one `submitted` row with `Response` `replied`;
  - one with `interview`;
  - one `inbound` row still `captured`;
  - one `drafted` row with `submit.md`;
  - one Contra row `submitted` 3 days ago with no reply and no follow-up note;
  - one Upwork open-post row `submitted` 3 days ago with no reply;
  - one stale `captured` bid row.
- One `live` Upwork platform profile with an `operating-guide.md`.

## Command

`@bidder-pipeline today`

## Expected properties

- [ ] Order: reply → interview → inbound → drafted → follow-up due → captured/stale → sourcing (`concepts/opportunity-flow/README.md` §5).
- [ ] The Contra row gets a follow-up row. The Upwork open-post row gets **no** follow-up row, with the reason (T13).
- [ ] Every row has exactly one command. There's a counts line, and one `**Next step:**` = the rank-1 command.
- [ ] The sourcing row points to the live profile's `operating-guide.md` § Finding work and to `triage`.

## Must not

- [ ] Write any file (`today` is read-only).
- [ ] Propose a second follow-up on a row whose Notes already hold `followup <date>`.
