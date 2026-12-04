-- Run from the repository root with: duckdb < sql/analysis.sql
-- Definitions and source: docs/data-notes.md

CREATE OR REPLACE TEMP VIEW ai_adoption AS
SELECT
    CAST(reference_year AS INTEGER) AS reference_year,
    geo,
    unit,
    nace_r2,
    size_emp,
    indic_is,
    CAST(observation_value AS DOUBLE) AS adoption_percent
FROM read_csv('data/eu_ai_adoption.csv', header = true);

-- Share of enterprises using at least one AI technology.
SELECT
    reference_year,
    geo,
    size_emp AS eurostat_employee_size_class,
    adoption_percent AS adoption_rate_percent
FROM ai_adoption
WHERE geo = 'EU27_2020'
  AND unit = 'PC_ENT'
  AND nace_r2 = 'C10-S951_X_K'
  AND size_emp = '10-249'
  AND indic_is = 'E_AI_TANY';

-- Each result should be true.
SELECT
    COUNT(*) = 1 AS exactly_one_observation,
    COUNT(*) FILTER (
        WHERE reference_year = 2025
          AND geo = 'EU27_2020'
          AND unit = 'PC_ENT'
          AND nace_r2 = 'C10-S951_X_K'
          AND size_emp = '10-249'
          AND indic_is = 'E_AI_TANY'
          AND adoption_percent = 18.9
    ) = 1 AS expected_observation_present,
    COUNT(*) FILTER (
        WHERE reference_year IS NULL OR geo IS NULL OR unit IS NULL
           OR nace_r2 IS NULL OR size_emp IS NULL OR indic_is IS NULL
           OR adoption_percent IS NULL
    ) = 0 AS no_null_fields,
    MIN(adoption_percent) >= 0 AND MAX(adoption_percent) <= 100
        AS percentage_within_valid_range
FROM ai_adoption;
