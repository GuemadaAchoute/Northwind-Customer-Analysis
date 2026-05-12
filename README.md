# Northwind Customer & Revenue Intelligence Report
### SQL Analysis Project | SQLite • Advanced Queries • Business Intelligence

---

## Project Overview

This project uses the classic Northwind database to answer 7 real business questions a data analyst would be asked by management. The analysis covers customer segmentation, product performance, revenue trends, churn risk, and employee rankings using advanced SQL techniques including multi-table JOINs, CASE WHEN logic, window functions, and date calculations.

---

## Tools & Database

| Tool | Purpose |
|---|---|
| SQLite | Database engine |
| SQLite Online | Query execution environment |
| Northwind Database | Industry-standard sample database (food distribution company) |

---

## Database Structure

The Northwind database models a fictional food distribution company with the following key tables:

- **Customers** — 91 customers across 21 countries
- **Orders** — purchase orders linked to customers and employees
- **Order Details** — line items with product, quantity, price, and discount
- **Products** — 77 products across 8 categories
- **Categories** — product groupings (Beverages, Dairy, Seafood, etc.)
- **Employees** — 9 sales representatives

---

## Queries & Business Questions

### Query 1 — Top 10 Customers by Revenue
**Question:** Who are our highest value customers?
**Skills:** 3-table JOIN, GROUP BY, ORDER BY, ROUND, LIMIT

### Query 2 — Sales Performance by Country
**Question:** Which countries generate the most revenue and highest value per customer?
**Skills:** COUNT DISTINCT, calculated columns, multi-table JOIN

### Query 3 — Customer Segmentation
**Question:** How do we classify customers by spending level?
**Skills:** CASE WHEN conditional logic, revenue thresholds (High/Mid/Low Value)

### Query 4 — Product Category Performance
**Question:** Which product categories drive the most revenue and average order value?
**Skills:** 4-table JOIN, multiple aggregations in one query

### Query 5 — Month over Month Revenue with Running Total
**Question:** How is revenue trending over time?
**Skills:** strftime() date functions, SUM() OVER() window function, cumulative totals

### Query 6 — Churn Risk Analysis
**Question:** Which customers haven't ordered recently and are at risk of leaving?
**Skills:** julianday() date logic, CASE WHEN risk classification, MAX()

### Query 7 — Employee Sales Performance Ranking
**Question:** Who are our top performing sales employees?
**Skills:** RANK() window function, string concatenation, 3-table JOIN

---

## Key Insights

- **B's Beverages (UK)** is the top customer by total revenue
- **USA, Germany, and Brazil** are the top 3 revenue-generating countries
- **Beverages and Dairy Products** lead in category revenue
- Most customers fall into the **High Risk churn category** due to the age of the dataset
- Employee revenue rankings reveal clear performance gaps between top and bottom performers

---

## SQL Skills Demonstrated

- Multi-table JOINs (up to 4 tables in a single query)
- GROUP BY with multiple aggregation functions
- CASE WHEN conditional segmentation
- Window functions: RANK() and SUM() OVER()
- Date calculations using strftime() and julianday()
- COUNT DISTINCT for unique entity counting
- Calculated columns and revenue formulas with discount logic

---

## Files

- `northwind_analysis.sql` — all 7 queries with comments and business context

---

## Dataset Source

Northwind Database — classic Microsoft sample database, SQLite version available at [github.com/jpwhite3/northwind-SQLite3](https://github.com/jpwhite3/northwind-SQLite3)

---

*Built by Guemada Achoute | Business Analytics & Information Systems, Penn State University*
