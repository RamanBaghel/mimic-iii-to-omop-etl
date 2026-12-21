-- ICD-9-CM to OMOP standard condition vocabulary mapping

SELECT DISTINCT
    source.concept_code AS icd9_code,
    source.concept_id AS source_concept_id,
    source.concept_name AS source_concept_name,
    target.concept_id AS standard_concept_id,
    target.concept_name AS standard_concept_name,
    target.vocabulary_id AS target_vocabulary

FROM `learnclinicaldatascience.mimic3_demo_omop.concept` source

JOIN `learnclinicaldatascience.mimic3_demo_omop.concept_relationship` cr
    ON source.concept_id = cr.concept_id_1

JOIN `learnclinicaldatascience.mimic3_demo_omop.concept` target
    ON cr.concept_id_2 = target.concept_id

WHERE source.vocabulary_id = 'ICD9CM'
    AND cr.relationship_id = 'Maps to'
    AND target.standard_concept = 'S'
    AND target.domain_id = 'Condition'
    AND source.invalid_reason IS NULL
    AND target.invalid_reason IS NULL
    AND cr.invalid_reason IS NULL;
