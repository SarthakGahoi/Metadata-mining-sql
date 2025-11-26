# Metadata-mining-sql

## Table of Contents

- [Overview](#overview)  
- [Technical Architecture](#technical-architecture)  
  - [Schema and Constraint Design](#schema-and-constraint-design)  
  - [High-Throughput Data Ingestion](#high-throughput-data-ingestion)  
  - [Advanced Query Execution Layer](#advanced-query-execution-layer)  
- [Analytical Modules](#analytical-modules)  
- [Dataset Characteristics](#dataset-characteristics)  
- [Core Competencies Demonstrated](#core-competencies-demonstrated)  
- [Execution Workflow](#execution-workflow)  
- [Conclusion](#conclusion)  
- [Author](#author)  

---

## Overview

This repository presents a fully engineered analytical framework designed to perform high-precision exploration, transformation, and inference on a large-scale audiovisual metadata corpus. The project integrates relational schema construction, bulk-data ingestion, multi-layered querying, and semantic decomposition to derive operationally meaningful insights from complex structured data.

All computational logic, including DDL, ingestion pipelines, and the complete suite of analytical queries, is contained within the SQL script. The dataset used for analysis is included as a CSV file.

---

## Technical Architecture

### Schema and Constraint Design

A normalized relational schema is implemented with:
- Primary key constraints  
- Extended text fields for multi-token metadata  
- Type-safe numeric fields for year and duration extraction  
- Schema refinement to support high-dimensional genre and country fields  

### High-Throughput Data Ingestion

Data is imported using a zero-copy bulk ingestion mechanism, enabling fast, reliable loading of large tabular datasets while preserving structural integrity.

### Advanced Query Execution Layer

The analytical layer utilizes:
- Window functions for rank-based distribution modeling  
- Token unnesting to convert multi-valued fields into atomic entries  
- Temporal analytics using calendar-aware date conversion  
- Lexical scanning for content classification  
- Country and genre density modeling through categorical decompositions  
- Cast and director-level retrieval based on substring and vector parsing  
- Duration parsing with numeric interval extraction  

---

## Analytical Modules (15 Real-World Problems)

1. **Content-Type Distribution Analysis** — Quantifies distribution across major content classifications.  
2. **Dominant Rating Identification** — Uses rank-windowing to determine leading rating categories per content type.  
3. **Year-Specific Release Extraction** — Isolates productions released within a specified calendar year.  
4. **Country Frequency Ranking** — Expands multi-country attributes to identify the highest-output regions.  
5. **Duration Outlier Detection** — Parses embedded duration fields and ranks long-form content.  
6. **Recent Additions Filtering** — Retrieves content added within a rolling five-year window.  
7. **Director-Centric Extraction** — Expands director tokens to isolate creator-specific filmographies.  
8. **Multi-Season Serial Analysis** — Identifies serialized productions exceeding a defined season threshold.  
9. **Genre Density Computation** — Performs multi-genre unnesting to quantify frequency distributions.  
10. **Country-Year Production Intensity** — Computes year-wise release counts for a selected country and calculates proportional output.  
11. **Documentary Classification** — Extracts instances containing documentary-related thematic markers.  
12. **Metadata Deficiency Detection** — Identifies records lacking directorial metadata.  
13. **Actor Ten-Year Activity Analysis** — Finds appearances of a specific performer within a trailing ten-year window.  
14. **Actor Frequency Ranking for a Specific Nation** — Ranks performers by occurrence frequency in productions from a selected country.  
15. **Lexical Content Sensitivity Classification** — Implements rule-based classification using targeted lexical triggers related to violent or lethal terms.  

---

## Dataset Characteristics

The tabular dataset includes:
- Content identifiers  
- Categorical content types  
- Directional and cast metadata  
- Country vectors  
- Date of addition  
- Release chronology  
- Duration intervals  
- Multi-genre embeddings  
- Descriptive narrative fields  

---

## Core Competencies Demonstrated

- Complex relational query engineering  
- Semantic token decomposition and unnesting  
- Temporal feature extraction  
- High-precision string processing  
- Multi-dimensional categorical modeling  
- Bulk ingestion and schema-first ELT workflow design  
- Analytical segmentation, ranking, and pattern isolation  
- Query-driven classification and metadata mining  

---

## Execution Workflow

1. Clone the repository  
2. Initialize a PostgreSQL environment  
3. Execute the schema and ingestion script  
4. Load the dataset via the COPY interface  
5. Run the analytical queries as individual modules or as a complete pipeline  

---

## Conclusion

This repository demonstrates a rigorously engineered data-analysis system capable of extracting structured intelligence from complex metadata environments. The project reflects proficiency in advanced SQL, relational modeling, semantic decomposition, and real-world analytical problem solving.

---

## Author

This project is part of my professional portfolio, showcasing advanced SQL and relational systems expertise.  
For any inquiries, feedback, or collaboration interest, please reach out https://www.linkedin.com/in/sarthak-gahoi/


Run the analytical modules individually or as a batch pipeline

Outcome

This repository demonstrates enterprise-grade analytical competency, showcasing the ability to architect, optimize, and operationalize complex SQL systems while addressing multi-dimensional real-world content intelligence problems
