# Data notes

## Source observations

- **Dataset:** Eurostat `isoc_eb_ai`, *Artificial intelligence by size class
  of enterprise*.
- **Observations:** 2021, 2023, 2024, and 2025; EU27 (`EU27_2020`);
  employee-size class `10-249`;
  indicator `E_AI_TANY` (uses at least one of the specified AI technologies);
  unit `PC_ENT` (percentage of enterprises); NACE scope `C10-S951_X_K`.
- **Values:** 2021: 7.05%; 2023: 7.38%; 2024: 12.64%; 2025: 18.9%.
- **Eurostat dataset:** <https://ec.europa.eu/eurostat/databrowser/view/isoc_eb_ai/default/table>
- **Dissemination API:** <https://ec.europa.eu/eurostat/api/dissemination/statistics/1.0/data/isoc_eb_ai>
- **API metadata:** <https://ec.europa.eu/eurostat/api/dissemination/statistics/1.0/meta/info/isoc_eb_ai>
- **API guidance:** <https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-getting-started>
- **API dataset last updated:** 2026-06-15 (as reported by the API when checked
  on 2026-12-04).

The CSV is a deliberately small, curated extract containing the four available
years for this exact combination of dimensions. The Eurostat API's `time`
dimension lists 2021, 2023, 2024, and 2025; there is no 2022 observation in
this extract. Dimension codes and numeric values are retained. The API returns
the 2025 value as 18.90 and reports no separate observation flag for these
values.

## Scope and interpretation

`E_AI_TANY` indicates enterprises using at least one of the AI technologies
covered by the indicator. `PC_ENT` is a percentage of enterprises, not a
percentage of workers, turnover, or the population. Eurostat labels `10-249`
as “From 10 to 249 persons employed.” It is an employee-size class proxy, not
the whole legal SME population; enterprises with 0–9 employees are outside it.

Eurostat describes `C10-S951_X_K` as all activities except agriculture,
forestry and fishing, and mining and quarrying, without the financial sector.
Accordingly, do not generalize this result to those excluded activities.

These are survey estimates for four time points, not a continuous annual
series: do not infer a 2022 value or assume the change happened evenly between
observations. They are not a census or causal estimate. This extract cannot
compare countries, sectors, or size classes, or explain why firms adopt AI.
Eurostat may revise data and metadata.

## Data dictionary

| Column | Meaning |
|---|---|
| `reference_year` | Observation reference year |
| `geo` | Reporting geography code |
| `unit` | Statistical unit (`PC_ENT`: percentage of enterprises) |
| `nace_r2` | NACE activity coverage code |
| `size_emp` | Employee-size class |
| `indic_is` | AI use indicator code |
| `observation_value` | Reported percentage value |

## Refreshing

Retrieve `isoc_eb_ai` from the dataset page or API. Preserve the dimensions
`geo`, `unit`, `nace_r2`, `size_emp`, and `indic_is`; check current metadata,
coverage, and observation flags. When changing the extract, update the expected
values in `sql/analysis.sql`, record the retrieval date and API revision here,
and do not silently combine different definitions or scopes.
