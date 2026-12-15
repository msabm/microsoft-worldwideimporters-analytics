# Microsoft Worldwide Importers — TradeFlow Analytics

## Project Overview

TradeFlow is a SQL-focused business analytics project built using Microsoft's WideWorldImporters sample database.

The project explores the operational database of a wholesale business, using Microsoft SQL Server and T-SQL to investigate commercial operations, customer behaviour, sales performance, purchasing activity, and inventory management.

The goal is to demonstrate practical relational database knowledge, structured SQL development, data exploration, and the ability to translate business data into meaningful insights.

## Project Objectives

- Explore and understand a real-world relational database.
- Investigate database schemas, tables, columns, and relationships.
- Develop SQL queries using joins, aggregations, subqueries, CTEs, and window functions.
- Analyse customer behaviour, sales performance, and product trends.
- Investigate data quality and validate analytical results.
- Develop reporting-ready datasets for business intelligence.
- Present selected business insights through Power BI.

## Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Relational database management |
| T-SQL | Database exploration and analytical queries |
| SQL Server Management Studio | SQL development and database administration |
| Git & GitHub | Version control and project documentation |
| Power BI | Business intelligence and visualisation (planned) |

## Database Overview

The project uses Microsoft's **WideWorldImporters OLTP sample database**, restored locally in SQL Server.

Initial exploration identified four main business schemas:

| Schema | Tables | Business Area |
|---|---:|---|
| Application | 15 | Shared reference and application data |
| Purchasing | 7 | Suppliers and procurement |
| Sales | 12 | Customers, orders and invoicing |
| Warehouse | 14 | Products and inventory |
| **Total** | **48** | |

The table counts include archive tables.

Initial database investigation has also covered:
- Database schemas and table structures.
- Column names, data types, and nullability.
- Primary key definitions.
- Foreign key relationships.
- Connections between customers, orders, order lines, products, and suppliers.

## Project Structure

```text
microsoft-worldwideimporters-analytics/
├── sql/
│   ├── exploration/
│   │   ├── 01_database_exploration.sql
│   │   └── 02_sales_data_profiling.sql
│   ├── analysis/
│   │   └── 01_customer_order_analysis.sql
│   └── reporting/
├── powerbi/
├── documentation/
└── README.md
```

## Work Completed

- [x] SQL Server environment setup.
- [x] WideWorldImporters database restoration.
- [x] Initial database structure and metadata exploration.
- [x] Identification of primary and foreign key relationships.
- [x] First customer order-volume analysis using SQL joins and aggregation.
- [x] Initial customer data profiling, including uniqueness, category distribution, and missing-value checks.

## Project Roadmap

1. **Database exploration:** Understand the available data, structure, and relationships.
2. **Data profiling:** Investigate actual records, data quality, and distributions.
3. **SQL analysis:** Develop increasingly advanced queries for commercial business questions.
4. **Business intelligence:** Prepare reporting datasets and develop Power BI dashboards.
5. **Documentation:** Record analytical findings, business insights, and technical decisions.

## Learning Goals

This project focuses on developing strong practical SQL skills and a deeper understanding of relational databases.

Rather than relying on predefined analytical datasets, the emphasis is on independently exploring an unfamiliar database, understanding how its tables connect, validating data, and building reliable business analysis from the ground up.

**Project Status:** In Progress — Database exploration and SQL development.