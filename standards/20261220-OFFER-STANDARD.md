# Offer Standard

Binding rules for everything `@bidder-offer` generates. An offer package is: cover letter · screening answers · deliverables · pricing · client questions · claims-map (see `skills/bidder-offer/skill.md` § write).

## Lead-facing artifacts

Everything in the package is read by a client before they commit money. Binding:

1. **Coherence:** every claim maps to profile evidence via `claims-map.md`, or is phrased as an assumption in the client-facing text.
2. **No fabricated proof:** no invented case studies, testimonials, client names, certifications, or metrics. Ever.
3. **Human reading:** the package reads like the operator wrote it — voice pass applied, platform tone respected, no template filler.
4. **AI-artifact scan:** before delivery, scan for generated-text tells (generic openers, hedge-stacking, "delve/unleash/leverage/robust/seamless"-class filler, uniform sentence rhythm). Report that the scan ran and what it found. Never claim output is "undetectable" or "AI-proof".
5. **No PII leak:** client-identifying data from intake stays in the opp directory, out of the package unless the client shared it publicly.

## Coherence rules

- **Problem first.** The cover letter opens with the client's problem in (or closely mirroring) their words. A generic self-introduction opener is a fail.
- **Claims ↔ evidence.** Every capability statement in client-facing text has a row in `claims-map.md`. `evidenced` rows cite the PROFILE.md path; `assumption` rows are phrased conditionally ("I'd validate X in week 1").
- **Scope shield.** `deliverables.md` always carries an explicit out-of-scope list. Unlisted extras become `@bidder-offer revise` events, not silent additions.
- **Specificity.** The cover letter names details only this brief contains; a letter that could be sent to another job unchanged fails (`concepts/winning-playbook/README.md` T6).
- **Tactics recorded.** `claims-map.md` ends with `## Tactics used` (playbook IDs) and `## Patterns used` (pattern-library IDs, or `none`) so outcomes can be measured.
- **Follow-up limit.** At most one unanswered follow-up per opportunity, and only where the platform lets a freelancer message first.
- **Screening fidelity.** Screening questions are answered verbatim-quoted then answered; never paraphrased into something easier.

## Pricing rules

- Price from the profile's **pricing posture band** for the engagement type; never from the client's budget ceiling.
- Walk-away floor from constraints is absolute — a job below it belongs to `@bidder-match decide - pass`, not to a discounted offer. The floor is tested on the price **net of the platform's fee** (dossier § Costs & fees; Upwork shows the exact fee per job); `pricing.md` shows the arithmetic.
- Presentation follows platform norm (fixed total / hourly / milestone table). Fixed-price work: milestone-gated payments named in `deliverables.md`.
- Flexibility is offered as scope change, not discount: "if budget is tight, here's the smaller version" — price recomputed from the band.

### Price position (binding)

`pricing.md` ends with `## Price position`: where the price sits against the observed market band and why.

- **Band source**, newest first: the opportunity's own visible competition (e.g. Freelancer's average bid, competing Fiverr Brief offers the operator pasted), then the newest `profiles/platforms/<platform>/<profile-id>/research/` file (`standards/20261220-PLATFORM-PROFILE-STANDARD.md` § Market research). Name the source and its date; research older than 60 days or a `thin` sample is indicative only.
- **Position:** `below` / `within` / `above` the band's median, with the reason in one line (evidence strength, scope, speed, risk taken on). `above` needs a stated reason the client can see in the cover letter (proof, guarantee, scope); `below` is allowed only above the floor and only as a deliberate cold-start choice the core profile allows.
- **Never:** below the floor net of fee; anchored to the client's budget ceiling; a price justified only by "competitors charge less".
- **Published price:** when the offer prices a change to a published listing at that listing's own published tier or extra (e.g. a buyer asks to add what a gig extra already covers), the published price is the band: `Price position: within — published <tier/extra> price`. Name the listing as the source.
- No band available → `Price position: no market band — priced from posture only` (allowed; `@bidder-presence research` is the suggested next improvement).

## Offer score (binding)

`write` and `review` grade the package so the operator knows whether to send it and what to improve first. The coherence audit (`skills/bidder-offer/skill.md` § Coherence audit) is the pass/fail floor; the score measures strength above it.

| # | Dimension | Weight | 5 = |
|---|-----------|--------|-----|
| O1 | Opening | 15 | the first two lines mirror the client's problem in their words and name the most relevant evidenced result (T5) |
| O2 | Specificity | 15 | details only this brief contains; could not be sent to another job unchanged (T6) |
| O3 | Proof fit | 15 | the proof shown matches this client's problem and is evidenced in `claims-map.md`; bridges stated honestly |
| O4 | Plan & scope | 15 | concrete approach, milestones with acceptance criteria, an out-of-scope list |
| O5 | Price & options | 10 | from the band, net of fee ≥ floor, price position stated, options or a paid first milestone where they fit (T10, T11) |
| O6 | Questions & next step | 10 | 1–3 questions that change scope or price; a low-friction next step |
| O7 | Platform fit | 10 | length, format and motion norms of § Platform adaptation; screening answered verbatim |
| O8 | Voice | 10 | reads like the operator (voice rules); AI-artifact scan clean or findings fixed |

**Arithmetic:** each dimension 0–5 with a one-line reason citing the package line (`offers/<offer-id>/<file>:L<n>`); Score = Σ(weight × points ÷ 5), sum shown. **Honesty cap:** any coherence-audit fail caps the score at 59. **Bands:** 85–100 `send` · 70–84 `send after the top fix` · <70 `rewrite`. **Weakest first:** improve the dimension with the most points recoverable (weight × (5 − points) ÷ 5), re-score once, and report both scores. Patterns from `.work.bidder/reference/OFFER_PATTERNS.md` with status `adopted` that fit the platform and motion are applied before scoring.

## Pattern library (`.work.bidder/reference/OFFER_PATTERNS.md`)

What has worked for this operator, by platform and motion: openings, proof framing, structure, price position, questions, closes. Each pattern carries the opp-ids behind it and a sample size; status `testing` → `adopted` or `dropped`. `@bidder-review monthly` proposes entries from outcomes; the operator approves them; `@bidder-offer write` applies `adopted` patterns and records them under `## Patterns used` in `claims-map.md`. A pattern is never treated as proven below 3 replies or wins.

## Platform adaptation

Format, length, and tone follow the target platform. `reference/PLATFORM_NOTES.md` (learned-in-practice notes) overrides this table when it carries a dated entry.

Shape also depends on the opportunity's **sales motion** (`bid` | `inbound` | `listing` — `concepts/platform-adaptation/README.md` § Sales motions): `bid` → proposal per the row below; `inbound` → short reply + the platform's quote structure; `listing` → package-change answer priced as an extra.

| Platform | Cover letter norm | Structure notes |
|----------|-------------------|-----------------|
| Upwork | 150–400 words; the first two lines decide whether the rest is read | Answer screening fields verbatim; fixed vs hourly per job; connects cost noted in fit.md, not in the offer |
| Freelancer | 200–500 words; bid amount + timeline are first-class fields | Public bid board: outcome framing beats feature lists; milestone table mandatory |
| Fiverr | 60–150 words + structured custom-offer fields; no cover-letter culture | Listing motion: the gig is the pitch; custom offers / Briefs carry price · delivery days · revisions · extras; requirements + not-included = scope shield |
| Malt | 80–200 words first reply, in the client's language; then a structured quote | Inbound only; daily rate (TJM) × days or fixed; net of Malt commission ≥ floor |
| Workana | 120–300 words; bid in the job's language (ES/PT/EN) | Keep the client's words verbatim + translation note; lower-budget culture — floor discipline |
| PeoplePerHour | 100–250 words; productize small scopes | Dual rail: Projects (bid) vs Hourlies (package fit); deliverable + price + turnaround first |
| Guru | 100–250 words shaped inside the workroom | Workroom negotiation expectation; questions.md doubles as clarification list |
| Truelancer | 100–250 words; value framing, never price race | Stricter client-quality gating; below-floor = pass, not discount |
| Contra | 80–200 words; conversational, no auction | Shortlist-and-converse; quote in-conversation from posture band; portfolio leads |
| Twine | 100–250 words; show samples early | Answer the brief in the brief's order; software briefs use standard framing |
| Direct email / referral | ≤250 words; memo style | Subject line mirrors the client's ask; attachment = deliverables table |
| LinkedIn / social DM | ≤120 words; no formal proposal | One question, one proof point, one CTA |

Per-platform mechanics, costs, red flags, and adaptation rules: `concepts/platform-adaptation/platforms/<platform>.md` (canonical registry: `concepts/platform-adaptation/README.md`).

**Project-type framing** (orthogonal to platform): build → milestones + acceptance criteria; integration → data-flow description + rollback plan; consult/advisory → discovery + recommendation structure; content/writing → sample-of-voice offer.

## Creative bridging (binding)

When the profile doesn't literally cover a required deliverable (fit.md bid mode `bridge`):

1. **Bridge from transferable capability.** Name the capability the bridge rests on ("the auth/integration pattern I've built three times covers the SSO piece").
2. **State the gap plainly.** One sentence, no euphemism, no claim inflation. "For the mobile app side, I'd start from the web API and validate on device in week 1."
3. **Prefer the adjacent solution.** Re-scope the deliverable to the strongest evidence-backed version and say why it serves the client's actual goal — a solved real problem beats a literal-but-shallow one.
4. **Learning-pledge only when verifiable.** Commit to a validation checkpoint inside the timeline ("working prototype by day 5"), never to a certification or outcome the schedule can't prove.
5. **Hard-gap stop.** If a required deliverable has no honest bridge, the offer is not written; hand back to `@bidder-match decide` (pass or renegotiate scope with the client via `questions.md`).

## Document clarity

Every package file follows the document clarity contract (`skills/SKILL_DEPENDENCIES.md`): Status/Needs header, exact references, separate Decisions / Open questions lists, exactly one `## Next action`, no leftover `REPLACE:*` tokens. The package's status is `In review` until the operator approves; the skill never marks `Approved`.
