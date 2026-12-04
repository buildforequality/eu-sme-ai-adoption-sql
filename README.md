# AI adoption among EU SMEs: a beginner-friendly data project

Explore a real business question using Eurostat data:

> How many EU businesses use AI, and has that changed?

## Headline

In 2025, **18.9%** of EU businesses in the 10–249 employee-size group reported
using at least one AI technology. This group is an SME proxy, not the complete
legal SME population.

## Try it—no coding needed

Open the [beginner-friendly browser playground](https://buildforequality.github.io/eu-sme-ai-adoption-sql/playground/), choose a question, and read the answer. You do not need to install anything, sign in, or write SQL. The data and database run in your browser.

![A beginner-friendly question, explanation, and real Eurostat result in the browser playground](docs/images/ai-adoption-query-result.png)

The playground includes two guided questions:

- **How many use AI now?** — the most recent result, for 2025.
- **Has AI use changed?** — all available survey years, shown in order.

The SQL is optional and hidden until you choose to see it. For people learning
to code, each example uses just `SELECT`, `ORDER BY`, and `LIMIT`.

The latest-rate example sorts the years newest-first and keeps one result. The
trend example sorts every measured year from oldest to newest.

## About the data

Source: [Eurostat dataset `isoc_eb_ai`](https://ec.europa.eu/eurostat/databrowser/view/isoc_eb_ai/default/table). Four observations are included: 2021 (7.05%), 2023 (7.38%), 2024 (12.64%), and 2025 (18.9%). There is no 2022 observation in this extract.

The employee-size group covers enterprises with 10–249 employees, not all SMEs.
The survey excludes agriculture, mining, and finance. Read the
[data notes](docs/data-notes.md) before drawing broader conclusions.

## For people who want to run the SQL themselves

The guided examples are also in [`sql/analysis.sql`](sql/analysis.sql). Install
[DuckDB](https://duckdb.org/docs/installation/) and run `duckdb < sql/analysis.sql`
from the repository root.

## Contents

- `data/eu_ai_adoption.csv` — the four observations used here.
- `sql/analysis.sql` — SQL queries and data-quality checks.
- `docs/data-notes.md` — source, definitions, coverage, and refresh guidance.
- `docs/findings.md` — concise interpretation and business implications.
- `playground/index.html` — guided, no-sign-in browser experience; SQL is optional.

The four measured years offer a simple view of change over time, but this is
not a continuous annual series, forecast, or causal analysis. Read the data
notes before drawing broader conclusions.
