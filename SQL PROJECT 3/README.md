# ShopLens – Online Shopping Database

## Project Description

ShopLens is an SQL-based online shopping database management and analytics project developed using SQLite and DB Browser for SQLite.

The project manages customer information, product details, orders, and order items. It also performs SQL-based data analysis to understand customer spending, product revenue, and monthly sales performance.

## Technologies Used

- SQLite
- DB Browser for SQLite
- SQL
- Python

## Database Tables

The project contains four main tables:

1. **Customers** – Stores customer details such as name, email, and city.
2. **Products** – Stores product information, categories, and prices.
3. **Orders** – Stores customer orders, dates, and order statuses.
4. **Order Items** – Stores products included in each order, their quantities, and unit prices.

## Week 3 – SQL Analytics and Database Optimization

### 1. Data Cleaning and Duplicate Removal

Identified and removed duplicate records from the `order_items` table using SQL.

- Identified 2,500 extra exact duplicate records.
- Retained one copy of each identical record.
- Final number of order item records: 2,503.

### 2. Common Table Expression (CTE)

Used a Common Table Expression to calculate customer-wise spending.

The query:
- Calculates total spending for each customer.
- Excludes cancelled orders.
- Uses JOIN and SUM() functions.
- Displays customers in descending order of spending.

### 3. Subquery Analysis

Used a nested subquery to identify products whose revenue is greater than the average product revenue within their respective categories.

SQL concepts used:
- Nested subqueries
- Aggregate functions
- GROUP BY
- HAVING
- JOIN

### 4. Creating SQL Views

Created two views to simplify data analysis.

**monthly_revenue**

Calculates total revenue for each month using order dates and order item details. Cancelled orders are excluded.

**customer_summary**

Displays customer information, total order count, and total spending.

### 5. Database Indexing

Created an index named `idx_orders_order_date` on the `order_date` column of the `orders` table.

Purpose:
- Improves searching and filtering by order date.
- Helps optimize queries involving order dates.

### 6. Data Validation

Performed database validation to check data consistency and integrity.

Validation included:
- Checking missing customer and product information.
- Checking invalid product prices.
- Checking invalid order item quantities.
- Checking invalid order dates.
- Checking foreign key relationships.

The foreign key validation query returned zero rows, indicating no foreign key violations.

### 7. Final Database Verification

Verified the record counts of all four database tables after completing the cleaning and analytics tasks.

## SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- Common Table Expressions (CTEs)
- Subqueries
- Aggregate Functions
- SQL Views
- Indexing
- Data Validation
- Foreign Key Constraints

## Project Files

| File | Description |
|---|---|
| `shoplens.db` | Main SQLite database |
| `ShopLens_backup.db` | Database backup |
| `ShopLens_SQL2.sql` | SQL source file |
| `ShopLens_SQL6.sql` | SQL source file |
| `generate_orders.py` | Python script for generating orders |
| `queries.sql` | Consolidated SQL analytics queries |
| `screenshots/` | Screenshots of Week 3 SQL operations |

## How to Run the Project

1. Install DB Browser for SQLite.
2. Open DB Browser for SQLite.
3. Select Open Database.
4. Open `shoplens.db`.
5. Navigate to the Execute SQL tab.
6. Open or paste the required SQL queries.
7. Click Execute All to run the queries.
8. View the results in the results grid.

## Conclusion

ShopLens demonstrates the practical application of SQL in database management and data analytics. Through this project, data cleaning, duplicate removal, CTEs, subqueries, views, indexing, and database validation were implemented to improve data quality and support efficient analysis of an online shopping database.