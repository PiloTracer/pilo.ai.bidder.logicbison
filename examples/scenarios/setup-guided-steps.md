# Scenario: guided setup, one step at a time

## Inputs

- Platform profile folder from `setup-upwork-personal.md`, with `setup-checklist.md` as in `examples/platforms/setup-score-EXAMPLE-upwork.md` (S1, S4, S7 done; S10 skipped).

## Command

`@bidder-presence setup upwork senior-backend - done S2`

## Expected properties

- [ ] S2 becomes `- [x] S2 (required) … — done <today>`; nothing else is ticked.
- [ ] Progress shown: required 3/6 · recommended 1/4.
- [ ] Shows only the next open item (S3): the action, where on Upwork, why (D7), and the follow-up command.
- [ ] Writes only `setup-checklist.md` and the open-items count in `PLATFORM_PROFILE.md`.

## Must not

- [ ] Tick S3, S5 or S6 without the operator saying so.
- [ ] Mark the profile `live`.
