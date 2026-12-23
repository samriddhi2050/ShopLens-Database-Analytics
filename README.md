# ShopLens – Online Shopping Database Management System

## 1. Project Overview

ShopLens is an SQL-based Online Shopping Database Management System developed using SQLite and DB Browser for SQLite.

The project focuses on managing online shopping data and analysing sales performance through SQL queries. It helps understand customer behaviour, product performance, order management, and revenue generation.

This project was developed as a multi-week SQL learning assignment.

## 2. Objectives

- Create and manage an online shopping database.
- Store customer, product, and order information.
- Perform data cleaning and remove duplicate records.
- Generate and analyse sales data using SQL.
- Identify top-selling products and customers.
- Analyse monthly and category-wise revenue.
- Understand customer purchasing behaviour.
- Generate useful business insights from database records.

## 3. Technologies Used

- **Database:** SQLite
- **Database Management Tool:** DB Browser for SQLite
- **Query Language:** SQL
- **Programming Language:** Python
- **Documentation:** Markdown
- **Version Control:** Git and GitHub
- **ER Diagram Tool:** diagrams.net

## 4. Database Structure

The ShopLens database contains four main tables:

### Customers
Stores customer information:
- customer_id (Primary Key)
- name
- email
- city
- phone

### Products
Stores product information:
- product_id (Primary Key)
- product_name
- category
- price
- stock

### Orders
Stores customer order information:
- order_id (Primary Key)
- customer_id (Foreign Key)
- order_date
- status

### Order_Items
Stores individual products included in orders:
- order_id (Foreign Key)
- product_id (Foreign Key)
- quantity
- unit_price

## 5. Project Features

### Week 1 – Database Creation
- Created the ShopLens database using SQLite.
- Created customer, product, and order tables.
- Defined primary keys and database relationships.
- Inserted sample customer, product, and order records.

### Week 2 – SQL Operations and Analysis
- Performed INSERT, SELECT, UPDATE, and DELETE operations.
- Used WHERE, ORDER BY, and LIMIT clauses.
- Applied INNER JOIN and aggregate functions.
- Analysed customer orders and product information.
- Used GROUP BY, COUNT(), and SUM().

### Week 3 – Database Expansion and Optimisation
- Expanded the database with 1,000 orders.
- Worked with the order_items table.
- Identified and removed duplicate records.
- Used Common Table Expressions (CTEs).
- Implemented subqueries.
- Created monthly_revenue and customer_summary views.
- Created an index on the order_date column.
- Performed database validation and foreign key checks.

### Week 4 – Sales Analytics and Reporting
Performed sales analysis using 10 business questions:

1. What are the top 5 products by revenue?
2. Who are the top 5 customers by spending?
3. Which month generated the highest revenue?
4. Which product category generated the highest revenue?
5. What is the distribution of order status?
6. Who are the repeat customers?
7. What is the average order value?
8. Which products have the highest sales quantity?
9. Which city generated the highest sales?
10. What are the monthly order trends?

### Key Analytical Findings

- Laptop generated the highest product revenue (₹11,221,000).
- Amit Roy was the highest-spending customer (₹2,390,110).
- June 2025 was the best-selling month (₹2,113,155).
- Electronics generated the highest category revenue (₹16,507,500).
- Delivered orders represented the largest order-status group (261 orders).
- All 15 customers appeared as repeat customers.
- Average order value was approximately ₹29,888.64.
- Headphones was the best-selling product by quantity (409 units).
- Kolkata generated the highest city-wise revenue (₹5,620,544).
- March, May, and July 2025 recorded the highest monthly order count (93 each).

## 6. Entity Relationship Diagram

An Entity Relationship Diagram (ERD) was created using diagrams.net to represent the database structure and relationships.

The diagram includes four entities:

- Customers
- Orders
- Order_Items
- Products

### Relationships

- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.

Files:
- ShopLens_ER_Diagram.drawio
- ShopLens_ER_Diagram.png

## 7. Project Folder Structure

```text
ShopLens/
│
├── shoplens.db
├── ShopLens_backup.db
│
├── ShopLens_SQL2.sql
├── ShopLens_SQL6.sql
├── report.sql
│
├── generate_orders.py
│
├── README.md
├── REPORT.md
│
├── ShopLens_ER_Diagram.drawio
├── ShopLens_ER_Diagram.png
│
└── screenshots/
    ├── Q1_Top_Products.png
    ├── Q2_Top_Customers.png
    ├── Q3_Best_Selling_Month.png
    ├── Q4_Category_Sales.png
    ├── Q5_Order_Status.png
    ├── Q6_Repeat_Buyers.png
    ├── Q7_Avg_Order_Value.png
    ├── Q8_Products.png
    ├── Q9_Cities.png
    └── Q10_Monthly.png
```

## 8. How to Run the Project

1. Download or clone the ShopLens repository from GitHub.
2. Open DB Browser for SQLite.
3. Open the `shoplens.db` database file.
4. Select the Execute SQL tab.
5. Open and execute the SQL files.
6. View the query results in the database browser.
7. Refer to REPORT.md for the detailed Week 4 sales analytics report.

## 9. Learning Outcomes

Through this project, I gained practical knowledge of:

- Relational database management.
- SQL queries and database operations.
- Primary keys and foreign keys.
- SQL joins and aggregate functions.
- Data cleaning and duplicate removal.
- CTEs, subqueries, views, and indexing.
- Sales and customer analytics.
- Database relationships and ER diagrams.
- Project documentation and GitHub management.

## 10. Conclusion

ShopLens demonstrates how SQL and relational databases can be used to manage online shopping information and analyse business performance.

The project combines database creation, data management, SQL operations, data cleaning, database optimisation, and sales analytics.

It also demonstrates how business questions can be answered using SQL queries and how the results can support better business decisions.

**Project Name:** ShopLens – Online Shopping Database Management System

**Database:** SQLite

**Project Focus:** Database Management and Sales Analytics


## 📊 Streamlit Sales Analytics Dashboard

ShopLens includes an interactive web-based dashboard developed using Python, Streamlit, Pandas, and SQLite.

### Dashboard Features

- Displays total customers, products, orders, and revenue.
- Visualizes category-wise revenue.
- Shows the top 5 products by revenue.
- Analyzes order statuses.
- Displays monthly order trends.
- Visualizes city-wise sales.

### Technologies Used

- Python
- Streamlit
- Pandas
- SQLite

### How to Run the Dashboard

**Step 1:** Install the required libraries.

```bash
py -m pip install streamlit pandas
```

**Step 2:** Open the project folder in Command Prompt.

**Step 3:** Run the following command.

```bash
py -m streamlit run app.py
```

**Step 4:** Open the local URL displayed in the terminal:

```text
http://localhost:8501
```

### Database Connection

The dashboard uses `shoplens_final.db`, which contains:

- 15 Customers
- 20 Products
- 1,000 Orders
- 2,503 Order Items

### Project Outcome

The Streamlit dashboard provides an interactive way to explore ShopLens sales data, understand business performance, and visualize important SQL analytics results.
