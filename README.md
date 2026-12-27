# SQL Data Warehouse Project

Welcome to my SQL Data Warehouse Project!

This project focuses on building a modern data warehouse using
Microsoft SQL Server, covering data ingestion, ETL processes,
data cleansing, integration, and dimensional modeling.

**Project Status:** In Progress

---

## 🏗️ Data Architecture

The project follows the Medallion Architecture, consisting
of three layers: Bronze, Silver, and Gold.

| Layer | Description |
|---|---|
| Bronze | Stores raw data from CRM and ERP source systems without transformations. |
| Silver | Cleans, standardizes, and prepares data for analysis. |
| Gold | Provides business-ready data through a dimensional model. |

```mermaid
flowchart LR
    CRM[CRM] --> B[Bronze Layer]
    ERP[ERP] --> B
    B --> S[Silver Layer]
    S --> G[Gold Layer]
    G --> BI[Reporting & Analytics]
```

---

## 📖 Project Overview

This project involves:

1. **Data Architecture:** Designing a modern data warehouse
   using the Medallion Architecture.
2. **ETL Development:** Extracting, transforming, and loading
   data from source systems.
3. **Data Quality:** Identifying and resolving data quality issues.
4. **Data Modeling:** Developing fact and dimension objects
   using a Star Schema.
5. **Data Validation:** Ensuring data accuracy and consistency.
6. **Documentation:** Documenting the architecture, data models,
   and ETL processes.

---

## 🚀 Project Requirements

### Building the Data Warehouse (Data Engineering)

#### Objective

Develop a modern data warehouse using SQL Server to consolidate
sales data, enabling analytical reporting and informed
decision-making.

#### Specifications

- **Data Sources:** Import data from two source systems
  (ERP and CRM) provided as CSV files.
- **Data Quality:** Cleanse and resolve data quality issues
  prior to analysis.
- **Integration:** Combine both sources into a single,
  user-friendly data model designed for analytical queries.
- **Scope:** Focus on the latest dataset only; historization
  of data is not required.
- **Documentation:** Provide clear documentation of the
  data model to support business stakeholders and analytics teams.

### BI: Analytics & Reporting

The data warehouse is designed to support future analysis of:

- Customer Behavior
- Product Performance
- Sales Trends

---

## 🛠️ Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Git & GitHub
- Draw.io
- Notion
- Visual Studio Code

---

## 📂 Repository Structure

```text
SQL-Data-Warehouse-Project/
│
├── 01_datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── 02_docs/
├── 03_scripts/
├── 04_tests/
├── README.md
└── LICENSE
```

- **01_datasets:** Original source datasets.
- **02_docs:** Architecture diagrams and project documentation.
- **03_scripts:** SQL scripts for database creation and ETL.
- **04_tests:** Data quality and validation scripts.

---

## 📜 License

This project uses the MIT License. See the LICENSE file for details.

---

## 🙏 Acknowledgments

This project is my personal implementation of the
[SQL Data Warehouse Project by Data with Baraa](https://github.com/DataWithBaraa/sql-data-warehouse-project)
 