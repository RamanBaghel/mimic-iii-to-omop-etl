-- Count source diagnosis records
SELECT COUNT(*) AS source_records
FROM `learnclinicaldatascience.mimic3_demo.DIAGNOSES_ICD`;

-- Count unique patients and admissions
SELECT
    COUNT(DISTINCT subject_id) AS total_patients,
    COUNT(DISTINCT hadm_id) AS total_admissions,
    COUNT(DISTINCT icd9_code) AS unique_diagnosis_codes
FROM `learnclinicaldatascience.mimic3_demo.DIAGNOSES_ICD`;

-- Check missing diagnosis codes
SELECT
    COUNTIF(icd9_code IS NULL) AS missing_codes
FROM `learnclinicaldatascience.mimic3_demo.DIAGNOSES_ICD`;

-- Check available clinical vocabularies
SELECT
    vocabulary_id,
    COUNT(*) AS total_concepts
FROM `learnclinicaldatascience.mimic3_demo_omop.concept`
WHERE vocabulary_id IN ('ICD9CM', 'SNOMED')
GROUP BY vocabulary_id;
