-- Instructions:
-- Copy the CTE definitions from 04_condition_occurrence.sql.
-- Replace its final SELECT statement with one of the
-- following validation queries at a time.


-- 1. Vocabulary mapping coverage

SELECT
    COUNT(*) AS total_records,
    COUNTIF(condition_concept_id != 0) AS mapped_records,
    COUNTIF(condition_concept_id = 0) AS unmapped_records,

    ROUND(
        100 * SAFE_DIVIDE(
            COUNTIF(condition_concept_id != 0),
            COUNT(*)
        ), 2
    ) AS mapping_percentage

FROM cond_occur;


-- 2. Investigate unmapped concepts

SELECT
    condition_source_value,
    condition_source_concept_id,
    COUNT(*) AS unmapped_records

FROM cond_occur

WHERE condition_concept_id = 0

GROUP BY
    condition_source_value,
    condition_source_concept_id

ORDER BY unmapped_records DESC;


-- 3. Check duplicate surrogate keys

SELECT
    condition_occurrence_id,
    COUNT(*) AS record_count

FROM cond_occur

GROUP BY condition_occurrence_id

HAVING COUNT(*) > 1;


-- 4. Check missing required fields

SELECT
    COUNTIF(person_id IS NULL) AS missing_person_id,
    COUNTIF(condition_concept_id IS NULL) AS missing_concept_id,
    COUNTIF(condition_start_date IS NULL) AS missing_start_date,
    COUNTIF(condition_type_concept_id IS NULL) AS missing_type_id

FROM cond_occur;


-- 5. Investigate one-to-many mappings

SELECT
    person_id,
    visit_occurrence_id,
    condition_source_value,
    seq_num,
    COUNT(*) AS output_records,
    COUNT(DISTINCT condition_concept_id) AS standard_concepts

FROM condition3

GROUP BY
    person_id,
    visit_occurrence_id,
    condition_source_value,
    seq_num

HAVING COUNT(*) > 1

ORDER BY output_records DESC;
