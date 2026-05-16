# 📞 Telecom Data Platform: End-to-End Database & Data Warehouse Solution

An enterprise-grade, end-to-end data engineering project featuring a relational transactional database (OLTP) and a fully optimized analytical Data Warehouse (OLAP) tailored for the Telecom industry. This platform tracks customer profiles, subscription lifecycles, real-time service consumption (Calls, SMS, Data), billing pipelines, historical dimension tracking, and database optimization techniques.

---

## 🏛️ Project Architecture & Modules

The platform is split into distinct architectural layers representing a standard enterprise data lifecycle:

### 1️⃣ Operational Database Layer (OLTP)
Implements a highly normalized relational schema designed for consistent write operations, transactional integrity, and day-to-day operations.
* **Tables:** Customers, Service Plans, Subscriptions, Cell Towers, Call Types, Extra Services (Bridge Table for VAS), and financial transaction tracking (Invoices, Payments).
* **Key Scripts:** * `1_DDL_Create_Tables.sql` (Schema setup with Primary/Foreign keys, and custom Check Constraints).
    * `2_DML_Insert_Data.sql` (Comprehensive production-grade mock data for system validation).
    * `3_Analysis_Queries.sql` (Core business-level validation queries).

### 2️⃣ Data Warehouse Layer (OLAP) - Snowflake Schema
Transforms operational data into an analytical model optimizing heavy read queries, reporting, and Business Intelligence (BI) metrics.
* **Dimensional Modeling:** Implements a multi-layered **Snowflake Schema** branching from specialized dimension tables into consolidated fact tables.
* **Key Scripts:**
    * `01_DDL_DIM_FACT_Tables.sql` (Defines optimized Dimension and Fact tables).
    * `02_ETL_Script.sql` (Data extraction, transformation, and load mapping from OLTP staging to OLAP production tables).

### 3️⃣ Slowly Changing Dimensions (SCD Type 2)
Preserves historical integrity within the warehouse. If a user modifies their billing plan or profile, the system archives historical consumption habits instead of overwriting records, allowing accurate point-in-time financial reporting.
* **Key Scripts:** `03_SCD_Implementation.sql` (Implements `VALID_FROM`, `VALID_TO`, and `IS_CURRENT` logic).

### 4️⃣ Database Optimization & Performance Tuning
Addresses large-scale hardware challenges including table scans, disk I/O overhead, and transaction blocking.
* **Indexing strategy (`04_Indexing.sql`):** Avoids critical database bottlenecks by replacing complete table scans with targeted Clustered and Non-Clustered index seek lookups.
* **Table Partitioning (`05_Table_Partitioning.sql`):** Physically divides massive transactional logging datasets (CDR and Data Logs) across multiple boundaries based on time ranges, dramatically accelerating analytical computation times.

### 5️⃣ Advanced Analytics & Reporting
* **Key Scripts:** `06_Analytical_Queries.sql` (Executes complex aggregation statements across 4+ table matrices to surface multi-layered KPI reports including revenue leaks, tower traffic density, and customer churn vulnerabilities).

---

## 📂 Project Directory Tree

```text
├── 📁 1_Database_Design_OLTP       # Relational transactional database definitions
├── 📁 2_Data_Warehouse_OLAP        # Snowflake modeling, ETL pathways, and SCD Type 2
├── 📁 3_Performance_&_Optimization  # Query speedup via Indexes and horizontal Partitioning
├── 📁 4_Advanced_Analytics         # Complex analytical reporting and multi-join insights
└── 📄 Phase 1 Solution.pdf         # Technical documentation and conceptual designs