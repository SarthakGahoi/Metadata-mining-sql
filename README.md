# Metadata-mining-sql

Overview

This repository encapsulates a full-stack analytical pipeline engineered to perform high-fidelity exploration, transformation, and inferential computation on a structured media-catalog dataset.
The project leverages relational algebraic operations, advanced PostgreSQL windowing constructs, semantic text decomposition, and multi-dimensional categorical expansion to derive actionable intelligence from a large-scale audiovisual metadata corpus.

The analytical workflow orchestrates:

Schema design & constraint engineering

Data ingestion via bulk-copy interfaces

Advanced computational querying across 15 real-world investigative problem statements

Genre decomposition, country unnesting, temporal inference, categorical scoring, and content classification

Pattern discovery through lexical parsing, ranking functions, outlier detection, and temporal-progressive feature slicing

All SQL logic resides within the uploaded script. 

SQL_query

Technical Architecture
1. Relational Schema Engineering

A normalized relational structure is deployed, comprising:

Primary key-enforced identifiers

Variable-length text blocks for multi-token fields

Type-safe year and duration extraction pipelines

Extended column capacity to accommodate multi-genre embeddings

Automated constraint-preserving schema alteration for downstream analytics

2. High-Bandwidth Data Ingestion

Data is bulk-loaded using PostgreSQL’s zero-copy ingestion mechanism with CSV header interpretation, concurrency-safe row handling, and deterministic delimiter resolution.

3. Intelligent Query Orchestration

The analytical engine implements:

Window functions for rank-stratified distribution profiling

String unnesting to expand multi-token lists into atomic records

Temporal analytics using server-time deltas and date normalization

Conditional segmentation pipelines for content-sensitivity classification

Character-vector searches for cast-based and director-based retrieval

Statistical density estimation for cross-year, cross-country content trends

Key Analytical Modules (15 Real-World Queries)
1. Content-Type Distribution Modeling

Decomposes the corpus into volumetric categories, contrasting long-form versus serialized content.

2. Rating Dominance Clustering

Applies rank-windowing to determine dominant rating classes per media-type category.

3. Temporal Release Isolation

Extracts single-year production clusters for targeted exploratory analysis.

4. Geospatial Content Density Ranking

Unnests multi-country fields and identifies the globally dominant content-producing regions.

5. Duration-Based Outlier Identification

Parses embedded duration fields, converts tokenized text to numeric intervals, and isolates the longest media entity.

6. Recency-Window Acquisition Analysis

Retrieves all content ingested within a rolling 5-year analytic window.

7. Director-Centric Retrieval Models

Expands comma-separated director fields into atomic rows and performs deterministic matching.

8. Multi-Season Serialized Content Detection

Identifies long-arc serialized productions exceeding 5-season thresholds.

9. Genre-Space Cardinality Analysis

Decomposes multi-genre embeddings to compute frequency densities across thematic clusters.

10. Country-Specific Yearly Production Intensity

Computes year-wise release counts for a specific nation and normalizes them to total content share.

11. Thematic Category Extraction

Performs substring-based genre detection to surface documentary-class content.

12. Creator-Void Detection

Finds content lacking curatorial metadata (absence of direction attributions).

13. Actor-Activity Temporal Slice

Identifies appearance counts for a specific performer in a trailing ten-year window.

14. Actor Frequency Modeling for a Target Country

Computes actor occurrence rankings in media produced by a selected country.

15. Lexical Toxicity Classification

Constructs a rule-driven classification layer labeling content as “restricted” or “unrestricted” based on violent or lethal lexemes.

All 15 analytical queries are implemented in the SQL script. 

SQL_query

Dataset Description

The dataset (CSV) includes:

Unique identifiers

Content-type markers

Directional and cast metadata

Country vectors

Temporal ingestion fields

Genre embeddings

Descriptive text blocks

Dataset file: Dataset_SQL.csv 

SQL_query

Core Competencies Demonstrated

Advanced relational query engineering

Unnest-driven multi-value field expansion

Temporal windowing & calendar-aware analytics

High-precision string operations & pattern extraction

Analytical segmentation & statistical ranking

Semantic metadata mining

ETL pipeline design in PostgreSQL

Large-scale categorical decomposition

Full query lifecycle automation from ingestion to insight generation

Potential Extensions

Integration with Airflow or Dagster for automated data-ops pipelines

Real-time visualization dashboards using Metabase/Superset

Embedding-based semantic similarity models (e.g., vectorizing descriptions)

Categorical prediction using ML models on structured output

Automated data quality scoring and lineage tracking

How to Use

Clone this repository

Initialize a PostgreSQL instance

Execute the schema & query script

Load the dataset through the COPY interface

Run the analytical modules individually or as a batch pipeline

Outcome

This repository demonstrates enterprise-grade analytical competency, showcasing the ability to architect, optimize, and operationalize complex SQL systems while addressing multi-dimensional real-world content intelligence problems
