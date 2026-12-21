# Clinical Data ETL: MIMIC-III to OMOP CDM

## Project Overview

This project focuses on transforming clinical data from MIMIC-III into the Observational Medical Outcomes Partnership (OMOP) Common Data Model using SQL-based ETL workflows in Google BigQuery.

The objective is to support healthcare data interoperability, clinical data standardization and observational medical research.

## Tech Stack

- Google Cloud Platform (GCP)
- Google BigQuery
- GoogleSQL
- MIMIC-III
- OMOP CDM
- ICD-9-CM
- SNOMED CT

## ETL Workflow

1. Extract diagnosis records from the MIMIC-III source dataset.
2. Perform source-to-target structural mapping.
3. Join diagnosis records with hospital admission data.
4. Identify ICD-9-CM source concepts.
5. Map source concepts to standard OMOP condition concepts using vocabulary relationships.
6. Generate surrogate keys for condition occurrence records.
7. Evaluate vocabulary mapping coverage and record counts.

## Source-to-Target Mapping

| MIMIC-III | OMOP CDM |
|---|---|
| subject_id | person_id |
| hadm_id | visit_occurrence_id |
| icd9_code | condition_source_value |
| admittime | condition_start_date |
| Generated surrogate key | condition_occurrence_id |
| ICD-9-CM source concept | condition_source_concept_id |
| Standard clinical concept | condition_concept_id |

## Vocabulary Mapping

Standard vocabulary mapping was implemented using the OMOP CONCEPT and CONCEPT_RELATIONSHIP tables.

The transformation identifies ICD-9-CM source concepts and maps them to valid standard concepts within the Condition domain.

## Results

| Metric | Result |
|---|---:|
| Original diagnosis records | 1,761 |
| Transformed records | 1,781 |
| Successfully mapped output records | 1,618 |
| Unmapped output records | 163 |
| Output-record mapping coverage | 90.85% |

The transformed dataset contains 20 additional records compared with the source dataset. One-to-many vocabulary mapping is a possible explanation and requires further validation.

## Data Quality Assessment

- Source and target record count comparison
- Vocabulary mapping coverage
- Identification of unmapped clinical concepts
- Investigation of one-to-many mappings

## Current Scope and Future Improvements

The current implementation focuses on the OMOP condition_occurrence table.

Future improvements include:

- Investigating unmapped clinical concepts
- Validating source-record preservation
- Permanent loading into an OMOP database
- Extending the transformation to additional OMOP tables
- Comprehensive OMOP CDM compliance validation

## Data Privacy

This project uses the MIMIC-III demo dataset. The repository contains SQL scripts and documentation only and does not include patient-level data.

## References

- [MIMIC-III](https://physionet.org/content/mimiciii/)
- [OHDSI OMOP Common Data Model](https://ohdsi.github.io/CommonDataModel/)
- [OHDSI Athena](https://athena.ohdsi.org/)
- [Google BigQuery](https://cloud.google.com/bigquery)
