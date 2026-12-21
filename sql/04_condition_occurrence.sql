-- MIMIC-III to OMOP CDM
-- Condition occurrence transformation
-- SQL dialect: GoogleSQL (BigQuery)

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

source_concepts AS (
    SELECT
        REPLACE(concept_code, '.', '') AS icd9_code,
        concept_id AS source_concept_id
    FROM `learnclinicaldatascience.mimic3_demo_omop.concept`
    WHERE vocabulary_id = 'ICD9CM'
        AND invalid_reason IS NULL
),

vocabulary_mapping AS (
    SELECT DISTINCT
        cr.concept_id_1 AS source_concept_id,
        target.concept_id AS standard_concept_id

    FROM `learnclinicaldatascience.mimic3_demo_omop.concept_relationship` cr

    JOIN `learnclinicaldatascience.mimic3_demo_omop.concept` target
        ON cr.concept_id_2 = target.concept_id

    WHERE cr.relationship_id = 'Maps to'
        AND cr.invalid_reason IS NULL
        AND target.standard_concept = 'S'
        AND target.domain_id = 'Condition'
        AND target.invalid_reason IS NULL
),

condition3 AS (
    SELECT DISTINCT
        c2.person_id,
        c2.visit_occurrence_id,
        c2.condition_source_value,
        c2.seq_num,

        COALESCE(sc.source_concept_id, 0)
            AS condition_source_concept_id,

        COALESCE(vm.standard_concept_id, 0)
            AS condition_concept_id,

        DATE(ma.admittime) AS condition_start_date,

        32817 AS condition_type_concept_id

    FROM condition2 c2

    JOIN `learnclinicaldatascience.mimic3_demo.ADMISSIONS` ma
        ON c2.visit_occurrence_id = ma.hadm_id
        AND c2.person_id = ma.subject_id

    LEFT JOIN source_concepts sc
        ON REPLACE(
            TRIM(c2.condition_source_value), '.', ''
        ) = sc.icd9_code

    LEFT JOIN vocabulary_mapping vm
        ON sc.source_concept_id = vm.source_concept_id
),

cond_occur AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                person_id,
                visit_occurrence_id,
                seq_num,
                condition_source_value,
                condition_concept_id,
                condition_source_concept_id
        ) AS condition_occurrence_id,

        person_id,
        condition_concept_id,
        condition_start_date,
        condition_type_concept_id,
        visit_occurrence_id,
        condition_source_value,
        condition_source_concept_id

    FROM condition3
)

SELECT * FROM cond_occur;
