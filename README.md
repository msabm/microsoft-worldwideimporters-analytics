# Microsoft Worldwide Importers — TradeFlow Analytics

## Project Overview

TradeFlow is a SQL-focused business analytics project built using Microsoft's WideWorldImporters sample database.

The project explores the operational database of a wholesale business, using Microsoft SQL Server and T-SQL to investigate commercial operations, customer behaviour, sales performance, purchasing activity, and inventory management.

The goal is to demonstrate practical relational database knowledge, structured SQL development, data exploration, and the ability to translate business data into meaningful commercial insights.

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

*Table counts include archive tables.*

Initial database investigation has covered:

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
│   │   ├── 02_sales_data_profiling.sql
│   │   ├── 03_customer_data_profiling.sql
│   │   └── 04_table_row_counts.sql
│   ├── analysis/
│   │   ├── 01_customer_order_analysis.sql
│   │   ├── 02_order_invoice_reconciliation.sql
│   │   ├── 03_product_performance_analysis.sql
│   │   └── 04_sales_trend_analysis.sql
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
- [x] Initial customer order-volume analysis using SQL joins and aggregation.
- [x] Customer data profiling covering record counts, category distribution, and missing-value checks.
- [x] Order-to-invoice reconciliation using SQL joins and aggregation.
- [x] Identified 3,085 orders without associated invoices, representing 4.19% of all orders.
- [x] Checked for orders associated with multiple invoices; no such cases were found.
- [x] Found that all 3,085 uninvoiced orders have a NULL value in `PickingCompletedWhen`.
- [x] Investigated the yearly distribution of uninvoiced orders.
- [x] Analysed product-level sales performance, revenue, units sold, and total profit.
- [x] Calculated product profit margins using revenue excluding tax.
- [x] Investigated differences in recorded profitability across selected product categories.
- [x] Started annual sales trend analysis using invoice data.
- [x] Investigated invoice date coverage and confirmed that 2016 contains data only up to 31 May.
- [x] Checked the `IsCreditNote` field and confirmed that no credit notes are present in the dataset.

### Order-to-Invoice Reconciliation: Key Findings

| Metric | Result |
|---|---:|
| Total orders | 73,595 |
| Orders with invoices | 70,510 |
| Orders without invoices | 3,085 |
| Invoiced order percentage | 95.81% |

**Uninvoiced orders by year:**

| Year | Total Orders | Uninvoiced Orders | Uninvoiced % |
|---|---:|---:|---:|
| 2013 | 19,450 | 438 | 2.25% |
| 2014 | 21,199 | 786 | 3.71% |
| 2015 | 23,329 | 1,204 | 5.16% |
| 2016 | 9,617 | 657 | 6.83% |
| **Total** | **73,595** | **3,085** | **4.19%** |

The proportion of uninvoiced orders increased across the four years, from 2.25% in 2013 to 6.83% in 2016.

### Product Performance Analysis: Key Findings

Product-level analysis has examined sales volumes, revenue excluding tax, total profit, and profit margins.

The analysis highlighted differences between products in sales performance and recorded profitability, demonstrating why revenue alone is not sufficient to assess product performance.

### Annual Sales Trend Analysis: Initial Findings

Annual revenue was calculated using invoice line values, excluding tax.

| Year | Revenue Excluding Tax |
|---|---:|
| 2013 | £45.71m |
| 2014 | £49.93m |
| 2015 | £53.99m |
| 2016 | £22.63m |

The dataset contains complete calendar years for 2013–2015, while 2016 only covers January to May. Therefore, direct annual comparisons involving 2016 would be misleading without adjusting for the different reporting periods.

## Upcoming Work

- [ ] Compare January–May sales performance across all available years.
- [ ] Investigate monthly sales patterns and seasonality.
- [ ] Calculate year-on-year and month-on-month growth using CTEs and window functions.
- [ ] Investigate why uninvoiced orders have not reached picking completion.
- [ ] Further investigate relationships between purchasing costs and product profitability.
- [ ] Prepare reporting-ready datasets.
- [ ] Develop a Power BI dashboard.

## Learning Goals

This project focuses on developing strong practical SQL skills and a deeper understanding of relational databases.

Rather than relying on predefined analytical datasets, the emphasis is on independently exploring an unfamiliar database, understanding how its tables connect, validating data, and building reliable business analysis from the ground up.

## Development Approach

Each analysis begins with database exploration and data validation before business queries are developed. SQL scripts are organised by purpose to keep the project reproducible, maintainable, and easy to extend.

**Project Status:** In Progress — Database exploration, customer profiling, product performance, and sales trend analysis.