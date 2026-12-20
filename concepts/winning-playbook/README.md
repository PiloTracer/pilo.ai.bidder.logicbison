# Winning playbook

How Bidder OS turns certified profiles into won contracts, beyond writing a good proposal. Used by `@bidder-presence`, `@bidder-match`, `@bidder-offer`, `@bidder-review`.

> **Evidence status.** These tactics are widely used freelance-practitioner heuristics, **not** measured results for your accounts — treat each as an `assumption` until your own tracker data confirms it. Every offer records the tactic IDs it used (`claims-map.md` § Tactics used) and the operator records client responses in the tracker, so `@bidder-review monthly` can say which tactics win **for you**. Promote or drop tactics from that evidence, not from this page.

## 1. The funnel — measure it, don't guess it

```text
presence ─► found/invited ─► offer sent ─► client replied ─► interview/call ─► won ─► reviewed ─► repeat/referral
```

Each arrow is a rate the operator can improve separately. Track per platform and per profile:

| Rate | From | Fix when low |
|------|------|--------------|
| Reply rate | tracker `Response` ≥ `replied` ÷ `submitted` | selection (§2) and the first two lines (§3) |
| Interview rate | `interview` ÷ `replied` | proof and plan (§3), pricing options |
| Close rate | `won` ÷ `interview` | call prep (§5), scope and risk handling |
| Inbound rate | invites / requests / orders per week | presence (§7) |

Below ~5 submitted offers on a platform, rates are noise — say so rather than conclude.

## 2. Selection — most wins are decided before writing

| ID | Tactic | Rule |
|----|--------|------|
| T1 | **Speed** | On `bid` platforms, offers sent within the first hours of a post get read more; set alerts (dossier § Search & discovery). Stale posts with crowded bid lists are low-value. |
| T2 | **Invites and inbound first** | Answer invites, briefs, and quote requests before browsing open posts — the client already chose you once. |
| T3 | **Client-quality filter** | Payment verified, hire history, specific brief. A weak client costs more than a missed job (`concepts/opportunity-fit/README.md`). |
| T4 | **Fit over volume** | Bid where the fit score is high; a pass is a win for the bid budget (connects, credits, time). |

## 3. The offer — what a client actually reads

| ID | Tactic | Rule |
|----|--------|------|
| T5 | **Problem-mirror opener** | First two lines: the client's problem in their words + the most relevant evidenced result. No greeting filler, no self-introduction. |
| T6 | **Specificity test** | If the cover letter could be sent to a different job unchanged, it fails. It must name details only this brief contains. |
| T7 | **One proof, linked** | One closely matching proof point with a link (portfolio item, repo, case study) beats a list of five. |
| T8 | **Mini-plan** | 3–5 numbered steps of how the work would go; it shows competence and makes the price feel earned. |
| T9 | **One sharp question** | A question that shows you read the brief and changes scope or risk — never filler. |
| T10 | **Small first milestone** | Make starting cheap in risk, not in price: a short paid first milestone (discovery, prototype, audit) with a clear deliverable. |
| T11 | **Scope options** | When budget is unknown or tight, offer 2–3 scope options priced from the band (core / recommended / extended). Flexibility is scope, never a discount. |
| T12 | **Short walkthrough video** | Where the platform allows attachments/links, a 60–90 s video walking through the plan. Optional; record as a tactic so review can measure it. |

Never: fake urgency, invented scarcity, invented reviews, guarantees of outcomes the operator doesn't control, or claims outside the claims map.

## 4. After sending

| ID | Tactic | Rule |
|----|--------|------|
| T13 | **One follow-up** | If the platform allows messaging the client before they reply, one short follow-up after 2–4 days that adds something new (a question answer, a relevant detail). Never more than one unanswered follow-up. On platforms where you can't message first (e.g. Upwork open posts, `estimated`), don't try to work around it. |
| T14 | **Fast replies** | When the client answers, reply within working hours the same day; response time is a ranking and conversion factor on most platforms (`estimated`). |

## 5. The call / interview

| ID | Tactic | Rule |
|----|--------|------|
| T15 | **Call prep sheet** | Before any call: agenda, the 3 scope questions that matter, the risks you see, your price options, your walk-away. `@bidder-offer interview <opp-id>` writes it. |
| T16 | **Confirm in writing** | After the call, a short message restating scope, acceptance criteria, milestones, and price — then the contract/offer on the platform. Unconfirmed verbal scope is scope creep. |
| T17 | **Hold price with scope** | Budget pushback → remove scope or change the milestone order; never cut the rate below the floor. |

## 6. After the win — the flywheel

| ID | Tactic | Rule |
|----|--------|------|
| T18 | **Deliver milestone 1 early** | The first delivery sets the review. Communicate proactively at agreed checkpoints. |
| T19 | **Ask for the review** | At a clean completion, ask for a review on-platform — once, plainly. Never trade reviews for discounts (against most platforms' terms). |
| T20 | **Turn work into evidence** | With the client's permission, add the delivery to the profile (`@bidder-profile update <id> - <delivery>`) and to platform portfolios (`@bidder-presence review <platform>`). Every win should make the next win easier. |
| T21 | **Repeat and referral** | Offer a natural next phase or a maintenance option at handover; repeat clients often also carry lower platform fees (PeoplePerHour, Workana, Malt per their dossiers). |

## 7. Presence that brings inbound

| ID | Tactic | Rule |
|----|--------|------|
| T22 | **Outcome headline** | Headline names the client and outcome, not the operator's job title. |
| T23 | **Niche over breadth** | One profile per niche (Upwork specialized profiles, separate Fiverr gigs); a generalist profile ranks and converts worse (`assumption`). |
| T24 | **Availability and response** | Keep availability current (Malt), answer messages fast, keep gigs active — inactivity costs ranking (`estimated`). |
| T25 | **Cold-start scope** | First 1–3 contracts: small, fast, well-bounded scopes at band prices to earn reviews (registry § Cold start). |

## 8. Experiments

Change **one** thing at a time (e.g. T12 video on/off, T11 options on/off) for ≥5 offers on one platform, record the tactic IDs, and compare reply rates in `@bidder-review monthly`. Small numbers prove little; the review states sample sizes.

## Next action

None — reference playbook. Tactics are adopted, changed, or dropped through dated `@bidder-review monthly` reports.
