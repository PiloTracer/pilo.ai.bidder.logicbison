# Platform kit: workana / senior-backend
Status: In review (2026-12-20)
Needs: operator confirms the commission tiers and connects allowance at https://help.workana.com/hc/es/articles/360040846094

> Reference example — fabricated but plausible; built from `examples/profiles/profile-EXAMPLE.md` and `concepts/platform-adaptation/platforms/workana.md`. Shows a Spanish-language Workana profile, commission arithmetic, a bid in the job's language, and a below-floor pass. Evidence paths are illustrative. Do not copy into a project.

## Account type

`personal` → freelancer profile, reviewed by Workana before clients see it. An agency profile category appears to exist (`estimated`); verify at help.workana.com before choosing it for a business.

## Profile copy (key fields, Spanish)

- **Título:** `Integraciones ERP y APIs | Sincronización de pedidos sin pérdida de datos`
- **Descripción, primeras líneas:** "Construyo y reparo las integraciones que mueven pedidos entre tu tienda y tu ERP. Mi conector Dynamics NAV ↔ web gestiona 12.000 pedidos al día sin pérdida de datos."
- **Habilidades:** Integración ERP · API REST · Python · PostgreSQL · Node.js · Microsoft Dynamics NAV.
- Write in the client's language (ES or PT). Portuguese is not in the profile's native list: a PT job is a bridge, flagged in `fit.md`.

## Rate and net-of-commission arithmetic

Commission is **per client, by what that client has paid you**: ~20% at the start, 10% above $300, 5% above $3,000 (dossier § Costs & fees; sources disagree on the starting band).

| Item | Arithmetic | Floor $85/h |
|------|------------|-------------|
| Hourly rate | $110 × 0.80 = $88.00/h at the starting tier | ✓ (never below $106.25) |
| Fixed bid below | $4,400 × 0.80 = $3,520 ÷ 40 h = $88.00/h | ✓ (whole job priced at the worst tier) |

Connects: the free plan includes 6 a week (`checked 2026-12-20 (search)`), not cumulative — spend them on scored posts only.

## First bid (bid motion, in the job's language)

Fictional post (México): "Necesito integrar Shopify con nuestro ERP (SAP Business One). Los pedidos se duplican. Presupuesto: USD 3.000–5.000."

> Pedidos duplicados entre Shopify y SAP Business One casi siempre vienen de reintentos sin control de duplicados. Lo he resuelto antes: mi conector NAV ↔ web gestiona 12.000 pedidos al día sin pérdida de datos.
>
> Así lo abordaría:
> 1. Diagnóstico (5 días): encontrar dónde se duplica cada pedido.
> 2. Corrección (2 semanas): reintentos con clave única, sin duplicados, y un informe diario de diferencias.
> 3. Entrega: runbook y dos semanas de soporte.
>
> Precio: USD 4.400 en tres hitos. ¿Usan el Service Layer de SAP Business One o una integración por archivos?

(91 words.) Price from the band; the client's range only confirmed the job is above the floor.

## Below-floor example (pass, not a discount)

Post: "Integración WooCommerce–ERP, presupuesto USD 250." At 20%, $250 nets $200 = 2.4 floor-hours; the smallest honest scope is ~30 h. → `@bidder-match decide <opp-id> - pass`. Low budgets are common here; floor discipline matters most.

## Setup checklist (first steps)

- [ ] S1 (required) Submit the Spanish profile for review; verify identity
- [ ] S2 (required) Add the three portfolio items in Spanish
- [ ] S3 (recommended) Decide on a paid plan only with the arithmetic: extra connects vs the jobs you would really bid on

## Next action

None — reference example; nothing to run.
