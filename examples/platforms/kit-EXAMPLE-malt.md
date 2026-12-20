# Platform kit: malt / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms seller eligibility from their country and the current commission at https://help.malt.com/hc/en-150/articles/29539691425938-How-does-the-Malt-commission-work-for-freelancers

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/malt.md`. Shows a Malt España profile in Spanish, day-rate (TJM) arithmetic net of commission, the visibility rules, and a first reply to a project request. Evidence paths are illustrative. Do not copy into a project.

## Account type

`personal` → individual freelancer profile (Malt documents freelance accounts and client/company buyer accounts; no agency seller account). **Eligibility check first:** Malt serves European markets; whether a freelancer based outside them can register and receive payouts is `unknown` — verify at help.malt.com before writing anything (setup S1).

## Visibility rules this profile must meet

(help.malt.com, `checked 2026-12-20 (search)`): photo · title · at least 4 skills · business category · one experience entry · status **available** · description ≥200 characters (write ≥200 words) · daily rate ≥ €100 · at least 5 areas of expertise to receive project opportunities · log in at least every 3 months or the profile leaves search · answer every proposal.

## Profile copy (key fields, Spanish — native per the profile)

- **Título:** `Integraciones ERP y sincronización de pedidos (Python, APIs)`
- **Descripción, primeras líneas:** "Si los pedidos de tu tienda y tu ERP no coinciden, construyo la integración que los mantiene sincronizados: reintentos seguros, sin duplicados y un informe de cada diferencia. Mi conector Dynamics NAV ↔ web gestiona 12.000 pedidos al día sin pérdida de datos."
- **Competencias (the first weigh most, `estimated`):** Integración ERP · API REST · Python · PostgreSQL · Microsoft Dynamics NAV · SAP Business One.
- French is a language gap: no French profile (the core profile lists English and Spanish only).

## TJM and net-of-commission arithmetic

| Item | Arithmetic | Floor $85/h |
|------|------------|-------------|
| TJM | 800 €/día ÷ 8 h = 100 €/h ≈ $108/h at EUR/USD 1.08 (`estimated`) | inside $85–$120 |
| First mission (10% commission, `estimated`) | 800 × 0.90 = 720 € ≈ $97.20/h | ✓ |
| Stress test at 15% | 800 × 0.85 = 680 € ≈ $91.80/h | ✓ |
| Minimum TJM that still clears the floor at 10% | $85 × 8 ÷ 1.08 ÷ 0.90 ≈ 700 €/día | margin 100 € |

Malt's commission terms changed several times and help pages conflict (UK no freelancer commission; elsewhere ~10% on a first mission, ~5% after 6 months with the same client) — read the rate on your own quote page.

## First reply to a project request (inbound motion)

Fictional request: "Necesitamos sincronizar el stock entre Prestashop y nuestro ERP (Business Central). ¿Disponibilidad en enero?"

> Hola, gracias por escribir. Sincronizar el stock entre Prestashop y Business Central es justo el tipo de integración que hago: mi conector NAV ↔ web gestiona 12.000 pedidos al día sin pérdida de datos. Business Central es el sucesor de NAV, pero aún no he entregado un proyecto sobre BC, así que el primer paso sería revisar el acceso a su API.
>
> Dos preguntas que cambian el alcance: ¿cuántas referencias tenéis, y el stock vive en uno o varios almacenes?
>
> Tengo disponibilidad desde el 12 de enero. ¿Hablamos 20 minutos esta semana?

(92 words.) The quote follows on Malt's structure: mission title, deliverables, days × TJM, start date, payment terms.

## Setup checklist (first steps)

- [ ] S1 (required) Verify you can register and be paid from your country; then create the freelancer account
- [ ] S2 (required) Fill every visibility field above; set status **available**
- [ ] S3 (required) Paste the Spanish title, description and skills; set TJM 800 €
- [ ] S4 (recommended) Ask past clients for Malt recommendations (real ones only)

## Next action

None — reference example; nothing to run.
