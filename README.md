# AI adoption among EU SMEs: a SQL-first snapshot

A compact, reproducible analysis of a practical business question:

> What share of EU enterprises in Eurostat's 10–249 employee size class used
> at least one AI technology in 2025?

## Headline

The reported rate was **18.9%**. The `10-249` employee class is used as an
SME proxy, not as the complete legal SME population. The result covers the
economic activities included in Eurostat's published survey scope.

## Query result

![DuckDB-WASM query returning the 2025 Eurostat AI adoption rate](docs/images/ai-adoption-query-result.png)

Run the same query in the [browser SQL playground](https://buildforequality.github.io/eu-sme-ai-adoption-sql/playground/).
It loads the included CSV and runs DuckDB-WASM locally in your browser.

## Run the analysis

Install [DuckDB](https://duckdb.org/docs/installation/) and run this from the
repository root:

```sh
duckdb < sql/analysis.sql
```

The script prints the headline observation followed by data-quality checks.

## Contents

- `data/eu_ai_adoption.csv` — the single source observation used here.
- `sql/analysis.sql` — SQL query and checks.
- `docs/data-notes.md` — source, definitions, coverage, and refresh guidance.
- `docs/findings.md` — concise interpretation and business implications.
- `playground/index.html` — the no-sign-in, browser-based SQL IDE.

This snapshot is a baseline, not a trend, forecast, or causal analysis. Its
coverage and interpretation limits matter; see the data notes before using it
to make broader claims.
