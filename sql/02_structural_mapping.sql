-- Structural mapping from MIMIC-III to OMOP CDM

WITH condition1 AS (
    SELECT DISTINCT
        subject_id,
        hadm_id,
        icd9_code,
        seq_num
    FROM `learnclinicaldatascience.mimic3_demo.DIAGNOSES_ICD`
),

condition2 AS (
    SELECT
        subject_id AS person_id,
        hadm_id AS visit_occurrence_id,
        icd9_code AS condition_source_value,
        seq_num
    FROM condition1
),

condition3 AS (
    SELECT
        c2.person_id,
        c2.visit_occurrence_id,
        c2.condition_source_value,
        c2.seq_num,
        DATE(ma.admittime) AS condition_start_date,
        32817 AS condition_type_concept_id,
        0 AS condition_concept_id
    FROM condition2 c2
    JOIN `learnclinicaldatascience.mimic3_demo.ADMISSIONS` ma
        ON c2.visit_occurrence_id = ma.hadm_id
        AND c2.person_id = ma.subject_id
)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY person_id, visit_occurrence_id,
                 seq_num, condition_source_value
    ) AS condition_occurrence_id,
    person_id,
    condition_concept_id,
    condition_start_date,
    condition_type_concept_id,
    visit_occurrence_id,
    condition_source_value
FROM condition3;
