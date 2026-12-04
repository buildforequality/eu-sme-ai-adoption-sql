-- Run from the repository root with: duckdb < sql/analysis.sql
-- Beginner-friendly examples matching the guided browser playground.
-- Source and definitions: docs/data-notes.md

CREATE OR REPLACE TEMP VIEW ai_adoption AS
SELECT
    CAST(reference_year AS INTEGER) AS year,
    CAST(observation_value AS DOUBLE) AS adoption_percent
FROM read_csv('data/eu_ai_adoption.csv', header = true)
WHERE geo = 'EU27_2020'
  AND unit = 'PC_ENT'
  AND nace_r2 = 'C10-S951_X_K'
  AND size_emp = '10-249'
  AND indic_is = 'E_AI_TANY';

-- Question 1: What is the latest available rate?
SELECT year, adoption_percent
FROM ai_adoption
ORDER BY year DESC
LIMIT 1;

-- Question 2: How has the rate changed across the years measured?
SELECT year, adoption_percent
FROM ai_adoption
ORDER BY year;

-- Data checks: each result should be true.
SELECT
    COUNT(*) = 4 AS four_observations,
    COUNT(*) FILTER (
        WHERE (year, adoption_percent) IN (
            (2021, 7.05), (2023, 7.38), (2024, 12.64), (2025, 18.9)
        )
    ) = 4 AS expected_values_present,
    COUNT(*) FILTER (
        WHERE year IS NULL OR adoption_percent IS NULL
    ) = 0 AS no_missing_values,
    MIN(adoption_percent) >= 0 AND MAX(adoption_percent) <= 100
        AS percentages_within_valid_range
FROM ai_adoption;
