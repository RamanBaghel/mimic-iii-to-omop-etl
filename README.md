# Clinical Data ETL: MIMIC-III to OMOP CDM

## Project Overview

This project implements a SQL-based Extract, Transform, and Load (ETL) workflow to transform clinical diagnosis data from MIMIC-III into the OMOP Common Data Model (CDM) using Google BigQuery.

The objective is to improve clinical data standardization, healthcare interoperability, and usability for observational research.

The current implementation focuses on the `condition_occurrence` table.

## Technologies Used

- Google Cloud Platform (GCP)
- Google BigQuery
- GoogleSQL
- MIMIC-III Demo Dataset
- OMOP Common Data Model
- ICD-9-CM
- SNOMED CT

## ETL Architecture

```mermaid
flowchart TD
    A[MIMIC-III Source Data] --> B[Data Extraction]
    B --> C[Structural Mapping]
    C --> D[Standard Vocabulary Mapping]
    D --> E[Condition Occurrence Transformation]
    E --> F[Data Quality Validation]
    F -.-> G[OMOP Data Loading - Planned]
```

## Source Tables

| Table | Description |
|---|---|
| DIAGNOSES_ICD | Patient diagnosis records |
| ADMISSIONS | Hospital admission information |
| CONCEPT | Clinical vocabulary concepts |
| CONCEPT_RELATIONSHIP | Relationships between clinical concepts |

## Source-to-Target Mapping

| MIMIC-III Source | OMOP Target |
|---|---|
| subject_id | person_id |
| hadm_id | visit_occurrence_id |
| icd9_code | condition_source_value |
| admittime | condition_start_date |
| Generated surrogate key | condition_occurrence_id |
| ICD-9-CM source concept | condition_source_concept_id |
| Standard clinical concept | condition_concept_id |

Hospital admission date is used as a proxy for the condition start date. Person and visit identifier compatibility requires further validation.

## Vocabulary Mapping

Clinical diagnosis codes are standardized using the OMOP CONCEPT and CONCEPT_RELATIONSHIP tables.

The transformation includes:

- ICD-9-CM code normalization
- Source concept identification
- Standard concept mapping using the Maps to relationship
- Filtering for valid standard concepts within the Condition domain
- Handling unmapped concepts using concept ID 0
- Supporting one-to-many vocabulary mappings
- Generating surrogate keys

## Results

| Metric | Result |
|---|---:|
| Original diagnosis records | 1,761 |
| Transformed records | 1,781 |
| Successfully mapped output records | 1,618 |
| Unmapped output records | 163 |
| Output-record mapping coverage | **90.85%** |
| Unmapped percentage | 9.15% |

The transformation achieved 90.85% output-record vocabulary mapping coverage.

The transformed output contains 20 additional records compared with the source dataset. One-to-many vocabulary mapping may explain this increase, although further validation is required.

## Repository Structure

```text
mimic-iii-to-omop-etl/
├── sql/
│   ├── 01_source_data_exploration.sql
│   ├── 02_structural_mapping.sql
│   ├── 03_vocabulary_mapping.sql
│   ├── 04_condition_occurrence.sql
│   └── 05_mapping_validation.sql
├── .gitignore
└── README.md
```

## SQL Workflow

| Script | Purpose |
|---|---|
| 01_source_data_exploration.sql | Explore source data and vocabulary availability |
| 02_structural_mapping.sql | Transform MIMIC-III fields into OMOP fields |
| 03_vocabulary_mapping.sql | Identify standard clinical concept mappings |
| 04_condition_occurrence.sql | Execute the complete condition transformation |
| 05_mapping_validation.sql | Evaluate mapping coverage and data quality |

## How to Run

1. Open Google BigQuery.
2. Ensure access to the MIMIC-III demo and OMOP vocabulary datasets.
3. Execute SQL scripts 01 through 04 in sequence.
4. Use the CTE definitions from script 04 with each validation query in script 05.
5. Review the transformation results and mapping coverage.

## Data Quality

The repository includes validation queries for:

- Source and transformed record counts
- Standard vocabulary mapping coverage
- Unmapped clinical concepts
- Duplicate surrogate keys
- Missing required fields
- One-to-many vocabulary mappings

Record counts and output-record mapping coverage have been evaluated. Additional validation checks remain pending.

## Future Improvements

- Investigate unmapped clinical concepts
- Validate source-record preservation
- Validate person and visit referential integrity
- Implement permanent data loading
- Extend the transformation to additional OMOP tables
- Automate ETL workflows
- Implement comprehensive OMOP data quality checks

## Data Privacy

This project uses the MIMIC-III demo dataset. No patient-level data, credentials, or clinical data exports are included in this repository.

## References

- [MIMIC-III Demo Dataset](https://physionet.org/content/mimiciii-demo/)
- [OHDSI OMOP Common Data Model](https://ohdsi.github.io/CommonDataModel/)
- [OHDSI Athena](https://athena.ohdsi.org/)
- [Google BigQuery](https://cloud.google.com/bigquery)

## Author

**Raman Baghel**

Healthcare Data Science | Clinical Data Engineering | Artificial Intelligence

- [GitHub](https://github.com/RamanBaghel)
- [Portfolio](https://raman-baghel-healthcare-ai.fine-lotus-5900.chatgpt.site/)
