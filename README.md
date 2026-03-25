# Healthcare Data Engineering Pipeline (Azure + Databricks + PySpark)


## Project Overview

This project demonstrates an end-to-end data engineering pipeline built using Databricks, PySpark, and Azure Data Lake, following the Medallion Architecture (Bronze → Silver → Gold).

The pipeline processes healthcare data including patients, providers, encounters, and claims, and transforms it into business-ready KPI tables for analytics and reporting.

## 🏗️ Architecture (Medallion Design)

### 🥉 Bronze Layer (Raw Data)
* Ingested raw healthcare data from source systems
* Stored data in original format without transformation
* Ensures data traceability and auditability

### 🥈 Silver Layer (Clean & Enriched Data)
* Performed data cleaning and schema standardization
* Handled null values and data inconsistencies
Created enriched datasets by joining:
* Encounters
* Claims
* Providers
* Departments
* CPT Codes

#### 🔧 Key Work:

Implemented join key standardization
Resolved mismatches (e.g., PROV001 vs H1-PROV001)
Created reusable join keys for consistent joins

### 🥇 Gold Layer (Business KPIs)
* Built multiple KPI tables to support analytics:


#### 📊 1. Accounts Receivable (AR) KPI
Total claims
Total claim amount
Total paid amount
Outstanding amount
Aging buckets (days in AR)


#### 📊 2. Claim Status KPI
Claim counts by status
Financial summaries by status



### 📊 3. Provider Performance KPI
Claims per provider
Total billed & paid amounts
Average days in AR
Provider-level insights



#### 📊 4. Encounter to Claim KPI
Total encounters
Encounters with claims
Encounters without claims



### 📊 5. Data Quality KPI
Missing patient count
Missing provider count
Missing department count
Missing CPT code count

## ⚙️ Tech Stack
Databricks
PySpark
Azure Data Lake Storage (ADLS)
Parquet / Delta (optional enhancement)
SQL (for validation & analysis)





## 📁 Project Structure
healthcare-data-pipeline/
│
├── bronze/
│ └── bronze_ingestion.py
│
├── silver/
│ ├── silver_emr_cleaning.py
│ ├── silver_claims_clean.py
│ ├── silver_joined_tables.py
│
├── gold/
│ └── gold_kpi_tables.py
│
└── README.md






## Key Highlights
* Designed and implemented Medallion Architecture
* Built end-to-end pipeline from raw to analytics
* Handled real-world data issues:
* Inconsistent join keys
* Missing values
* Schema mismatches
* Created business-focused KPIs
* Used PySpark transformations for scalable processing

### 🧠 Learnings & Challenges

* Resolved join failures caused by inconsistent ID formats
* Learned importance of data standardization before joins
* Implemented data quality monitoring using KPI tables
* Understood how to structure data pipelines for production


### 📊 Future Improvements
* Convert all tables to Delta Lake format
* Add partitioning for performance optimization
* Create Power BI / Tableau dashboard
* Implement workflow orchestration (ADF / Airflow)
* Add CI/CD pipeline for deployment



### 📌 Conclusion


This project simulates a real-world healthcare data platform where raw data is transformed into meaningful business insights. It demonstrates strong capabilities in:

* Data engineering fundamentals
* Distributed data processing
* Data modeling & transformation
* Building analytics-ready datasets


### 👨‍💻 Author
 
#### Aayushi 
Data Engineer | PySpark | Databricks | Azure