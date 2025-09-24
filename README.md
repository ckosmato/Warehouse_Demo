# 📊 Data AI Week 2: Data Warehouse Project

Welcome to the Data AI Week 2 project!  
This repository demonstrates a modern data warehouse architecture using PostgreSQL, ETL pipelines, and layered data modeling (Bronze, Silver, Gold).  
It includes sample datasets, SQL scripts, and reporting views for analytics and business intelligence.

---

## 🗂️ Project Structure

- **datasets/**: Raw CSV files for ingestion.
- **scripts/**: SQL scripts for DDL, ETL procedures, and reporting views.
- **tests/**: Data quality checks for each layer.
- **docs/**: Documentation and diagrams.

---

## 🏗️ Data Flow Overview

![Data Flow Diagram](docs/data_flow_diagram.png)

- **Bronze Layer**: Raw ingestion from source CSVs.
- **Silver Layer**: Cleansed and standardized data.
- **Gold Layer**: Business-ready star schema for analytics.

---

## 🛠️ How to Run

1. **Start PostgreSQL with Docker**  
   ```sh
   docker-compose up -d
   ```
   (See [`docker-compose.yml`](docker-compose.yml))

2. **Create Schemas & Tables**  
   Run DDL scripts in:
   - [`scripts/bronze/ddl_bronze.sql`](scripts/bronze/ddl_bronze.sql)
   - [`scripts/silver/ddl_silver.sql`](scripts/silver/ddl_silver.sql)
   - [`scripts/gold/ddl_gold.sql`](scripts/gold/ddl_gold.sql)

3. **Load Data**  
   Execute stored procedures:
   - Bronze: `CALL bronze.load_bronze();`
   - Silver: `CALL silver.load_silver();`

4. **Reporting & Analytics**  
   Use views from [`scripts/gold/reporting.sql`](scripts/gold/reporting.sql) for insights.

---

## 🧪 Data Quality

Quality checks for each layer are in:
- [`tests/bronze_quality_checks.sql`](tests/bronze_quality_checks.sql)
- [`tests/silver_quality_checks.sql`](tests/silver_quality_checks.sql)
- [`tests/gold_quality_checks.sql`](tests/gold_quality_checks.sql)

---

## 📦 Data Mart & Dashboard

![Data Mart](docs/Data_mart.png)
![Dashboard](docs/Dashboard.png)

---

## 📊 Data Visualization

Data visualizations and dashboards were created using **Tableau**.

---

## 🚀 What I Learned & Improved

- **Star Schema Design:** Built a business-ready star schema using SQL, including views and CTEs for dimensional modeling.
- **Reporting:** Developed reporting layers and analytical queries for business insights.
- **ETL & Data Quality:** Improved ETL skills and implemented data quality checks at each layer.
- **Data Visualization:** Enhanced my ability to create interactive dashboards and visualizations in Tableau.
---

## 📖 Naming Conventions

See [`docs/naming_conventions.md`](docs/naming_conventions.md) for standards on schemas, tables, columns, and procedures.

---

## 📄 License

MIT License. See [`LICENSE`](LICENSE).