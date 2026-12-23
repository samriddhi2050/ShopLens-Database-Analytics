# ShopLens – Sales Analytics Report

## 1. Project Overview

ShopLens is an SQL-based Online Shopping Database Management System developed using SQLite and DB Browser for SQLite.

The main purpose of this project is to analyse online shopping data and generate useful business insights using SQL queries.

This Week 4 project focuses on sales analytics, customer behaviour, product performance, order status, and monthly sales trends.

## 2. Tools and Technologies Used

- **Database:** SQLite
- **Software:** DB Browser for SQLite
- **Query Language:** SQL
- **Documentation:** Markdown
- **Version Control:** Git and GitHub

## 3. Database Structure

The project contains four main tables:

1. **Customers:** Stores customer information such as customer ID, name, email, city, and phone number.
2. **Products:** Stores product information such as product ID, product name, category, price, and stock.
3. **Orders:** Stores order information such as order ID, customer ID, order date, and order status.
4. **Order_Items:** Stores the products included in each order, including quantity and unit price.

## 4. Business Questions and SQL Analysis

### Q1. What are the Top 5 Products by Revenue?

**SQL Query:**

```sql
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;
```

**Result:**

| Product | Total Revenue |
|---|---:|
| Smartphone | 3000 |
| Keyboard | 2000 |
| Headphones | 1500 |
| Laptop | 1000 |

**Insight:** Smartphone generated the highest revenue of ₹3,000.

**Recommendation:** Maintain sufficient Smartphone stock to meet customer demand.

### Q2. Who Are the Top 5 Customers by Spending?

**SQL Query:**

```sql
SELECT
    customer_id,
    name,
    total_orders,
    total_spending
FROM customer_summary
ORDER BY total_spending DESC
LIMIT 5;
```

**Result:**

| Customer | Total Orders | Total Spending |
|---|---:|---:|
| Amit Roy | 3 | 4500 |
| Rahul Sharma | 3 | 3000 |
| Priya Das | 3 | 0 |
| Sneha Gupta | 3 | 0 |
| Arjun Singh | 3 | 0 |

**Insight:** Amit Roy is the highest-spending customer, with total spending of ₹4,500.

**Recommendation:** Introduce loyalty rewards and personalised offers for high-spending customers.

### Q3. Which Month Generated the Highest Revenue?

**SQL Query:**

```sql
SELECT
    month,
    total_revenue
FROM monthly_revenue
ORDER BY total_revenue DESC
LIMIT 1;
```

**Result:**

| Month | Total Revenue |
|---|---:|
| 2026-01 | 7500 |

**Insight:** January 2026 generated the highest monthly revenue of ₹7,500.

**Recommendation:** Analyse successful sales activities from January and use similar strategies in future months.

### Q4. Which Product Category Generated the Highest Revenue?

**SQL Query:**

```sql
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.category
ORDER BY total_revenue DESC;
```

**Result:**

| Category | Total Revenue |
|---|---:|
| Electronics | 7500 |

**Insight:** Electronics generated ₹7,500 in the recorded sales data.

**Recommendation:** Continue monitoring Electronics sales and explore opportunities to increase sales in other categories.

### Q5. What Is the Distribution of Order Status?

**SQL Query:**

```sql
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;
```

**Result:**

| Order Status | Total Orders |
|---|---:|
| Delivered | 21 |
| Shipped | 10 |
| Pending | 9 |

**Insight:** Delivered orders represent the largest group, with 21 orders.

**Recommendation:** Focus on processing pending orders and delivering shipped orders on time.

### Q6. Who Are the Repeat Customers?

**SQL Query:**

```sql
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;
```

**Result:**

| Customer | Total Orders |
|---|---:|
| Rahul Sharma | 3 |
| Priya Das | 3 |
| Amit Roy | 3 |
| Sneha Gupta | 3 |
| Arjun Singh | 3 |
| Riya Sen | 3 |
| Karan Mehta | 3 |
| Ananya Bose | 3 |
| Vikash Kumar | 3 |
| Neha Paul | 3 |
| Sourav Ghosh | 2 |
| Pooja Roy | 2 |
| Rohan Das | 2 |
| Megha Sharma | 2 |
| Aditya Sen | 2 |

**Insight:** All 15 customers are repeat customers. Ten customers placed three orders each, while five placed two orders each.

**Recommendation:** Introduce loyalty programmes and repeat-purchase discounts to maintain customer engagement.

### Q7. What Is the Average Order Value?

**SQL Query:**

```sql
SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.order_id
);
```

**Result:**

| Average Order Value |
|---:|
| 3750 |

**Insight:** The average value of a non-cancelled order is ₹3,750.

**Recommendation:** Use product bundles and special offers to encourage customers to increase their order value.

### Q8. Which Products Have the Highest Sales Quantity?

**SQL Query:**

```sql
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;
```

**Result:**

| Product | Quantity Sold |
|---|---:|
| Keyboard | 4 |
| Smartphone | 3 |
| Laptop | 2 |
| Headphones | 1 |

**Insight:** Keyboard is the best-selling product by quantity, with four units sold.

**Recommendation:** Maintain sufficient Keyboard stock to meet customer demand.

### Q9. Which City Generated the Highest Sales?

**SQL Query:**

```sql
SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.city
ORDER BY total_revenue DESC;
```

**Result:**

| City | Total Revenue |
|---|---:|
| Delhi | 4500 |
| Kolkata | 3000 |

**Insight:** Delhi generated the highest revenue of ₹4,500, followed by Kolkata with ₹3,000.

**Recommendation:** Focus on the Delhi market while introducing promotional offers to increase sales in Kolkata.

### Q10. What Are the Monthly Order Trends?

**SQL Query:**

```sql
SELECT
    strftime('%Y-%m', order_date) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY strftime('%Y-%m', order_date)
ORDER BY month;
```

**Result:**

| Month | Total Orders |
|---|---:|
| January 2026 | 26 |
| February 2026 | 14 |

**Insight:** January recorded 26 orders, while February recorded 14 orders.

**Recommendation:** Analyse January's successful sales activities and apply similar strategies to improve future monthly order volumes.

## 5. Summary of Findings

The following are the major findings from the sales analytics:

1. Smartphone generated the highest product revenue.
2. Amit Roy was the highest-spending customer.
3. January 2026 was the best-selling month.
4. Electronics generated the recorded category revenue.
5. Delivered orders were the largest order-status group.
6. All 15 customers in the customer table were repeat customers.
7. Average order value was ₹3,750.
8. Keyboard was the best-selling product by quantity.
9. Delhi generated more revenue than Kolkata.
10. January had more orders than February.

## 6. Conclusion

The ShopLens Sales Analytics project demonstrates how SQL can be used to analyse online shopping data and generate meaningful business insights.

Using SQL queries, joins, aggregate functions, GROUP BY, HAVING, subqueries, and database views, the project analysed product revenue, customer spending, order status, repeat customers, and monthly sales trends.

The analysis can help businesses understand customer behaviour, identify popular products, monitor sales performance, and make better business decisions.

This project improved practical knowledge of SQL, SQLite, database management, and data analysis.

## 7. Project Files

- `shoplens.db` – Main SQLite database.
- `ShopLens_backup.db` – Database backup.
- `report.sql` – SQL queries for Week 4 business analysis.
- `README.md` – Main project documentation.
- `REPORT.md` – Week 4 sales analytics report.
- `ShopLens_SQL2.sql` – Previous SQL work.
- `ShopLens_SQL6.sql` – Previous SQL work.
- `generate_orders.py` – Python script used for order generation.
- `screenshots/` – Screenshots of SQL queries and their outputs.

---

**Project: ShopLens – Online Shopping Database Management System**

**Technology: SQLite and SQL**

**Week 4: Sales Analytics Report**