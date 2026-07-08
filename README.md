# Elevate Labs - SQL Data Analysis (Task 3)

## Project Overview
This repository contains the deliverables for Task 3 of the Data Analyst Internship at Elevate Labs. The primary objective is to use SQL queries to extract, manipulate, and analyze structured transactional data from an e-commerce database using MS SQL Server (SQL Server Management Studio - SSMS).

---

## Database Schema & Environment
* **Database Engine:** Microsoft SQL Server (MS SQL Server)
* **Dataset Source:** E-Commerce Dataset for SQL Analysis (imported as a flat table named `ecommerce_dataset`)
* **Key Features:**
  * `order_id` (Varchar/Alphanumeric String with text characters)
  * `customer_id` (Varchar/Alphanumeric String with text characters)
  * `review_id` (Varchar/Alphanumeric String with text characters)
  * `quantity` (Integer)
  * `unit_price` (Decimal)
  * `order_date` (Date)
  * `product_name` (Varchar)
  * `category` (Varchar)
  * `country` (Varchar)

---

## SQL Query Deliverables & Breakdown

The complete SQL script (`task3_queries.sql`) uploaded in this repository achieves the following analytical milestones:

### a. Data Retrieval, Filtering, & Aggregation
* **Concepts Used:** `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`
* **Objective:** Computes total quantity ordered and total revenue across countries, filtering out low-cost transactions and isolating high-volume regions.

### b. Advanced Joins
* **Concepts Used:** `INNER JOIN`, `LEFT JOIN`, CTEs (Common Table Expressions)
* **Objective:** Simulates relational multi-table logic on flat transactional data by joining aggregated product categories and regional metrics to avoid cross-product row explosions.

### c & d. Subqueries & Aggregate Functions
* **Concepts Used:** `SUM()`, `AVG()`, `COUNT()`, Nested Subqueries
* **Objective:** Dynamically calculates overall platform Key Performance Indicators (Total Revenue, Average Order Value, Total Items Sold) and utilizes nested subqueries to filter rows exceeding global averages.

### e. Database Views
* **Concepts Used:** `CREATE VIEW`
* **Objective:** Establishes a permanent virtual reporting layer (`Vw_Category_Performance`) summarizing performance by category for rapid executive decision-making without rewriting query logic.

### f. Performance Optimization
* **Concepts Used:** `CREATE NONCLUSTERED INDEX`
* **Objective:** Builds targeted optimization structures on frequently filtered columns (`country`, `order_date`) to speed up common real-world lookup routines.

---
