# ShopLens – Week 4 Sales Analytics Report

## 1. Project Overview

ShopLens is an online shopping database management and sales analytics project developed using SQLite and DB Browser for SQLite.

Week 4 focuses on analysing sales data, identifying business trends, and generating useful business recommendations.

## 2. Database Summary

| Table | Records |
|---|---:|
| Customers | 15 |
| Products | 20 |
| Orders | 1,000 |
| Order Items | 2,503 |

## 3. Business Questions and Findings

### Q1. Top 5 Products by Revenue

| Product | Revenue |
|---|---:|
| Laptop | 11,221,000 |
| Smartphone | 3,903,000 |
| Cookware Set | 1,836,000 |
| Mixer Grinder | 1,428,000 |
| Headphones | 817,500 |

**Insight:** Laptop generates the highest revenue.

**Recommendation:** Maintain sufficient Laptop inventory.

### Q2. Top 5 Customers by Spending

| Customer | Orders | Spending |
|---|---:|---:|
| Amit Roy | 67 | 2,390,110 |
| Ananya Bose | 67 | 2,369,611 |
| Neha Paul | 67 | 2,335,681 |
| Arjun Singh | 67 | 2,322,681 |
| Rohan Das | 66 | 2,261,115 |

**Insight:** Amit Roy is the highest-spending customer.

**Recommendation:** Introduce loyalty rewards for high-spending customers.

### Q3. Best-Selling Month

| Month | Revenue |
|---|---:|
| June 2025 | 2,113,155 |

**Insight:** June 2025 generated the highest monthly revenue.

**Recommendation:** Analyse successful sales activities during this month.

### Q4. Category-wise Revenue

| Category | Revenue |
|---|---:|
| Electronics | 16,507,500 |
| Home & Kitchen | 3,931,044 |
| Fashion | 1,682,624 |
| Books | 594,200 |

**Insight:** Electronics is the highest-revenue category.

**Recommendation:** Maintain Electronics inventory and improve sales in other categories.

### Q5. Order Status Analysis

| Status | Orders |
|---|---:|
| Delivered | 261 |
| Shipped | 250 |
| Pending | 249 |
| Cancelled | 240 |

**Insight:** 249 orders are pending.

**Recommendation:** Improve order processing and delivery efficiency.

### Q6. Repeat Customers

All 15 customers have placed multiple orders.

- 10 customers placed 67 orders each.
- 5 customers placed 66 orders each.

**Insight:** All registered customers are repeat customers.

**Recommendation:** Introduce loyalty programmes and repeat-purchase discounts.

### Q7. Average Order Value

**Average Order Value: 29,888.64**

**Insight:** The average value of a non-cancelled order is approximately 29,888.64.

**Recommendation:** Introduce product bundles and special offers to increase order value.

### Q8. Best-Selling Products by Quantity

| Product | Quantity Sold |
|---|---:|
| Headphones | 409 |
| Jeans | 408 |
| Mixer Grinder | 408 |
| Cookware Set | 408 |
| Artificial Intelligence | 408 |

**Insight:** Headphones have the highest sales quantity.

**Recommendation:** Maintain sufficient stock of popular products.

### Q9. City-wise Sales

| City | Revenue |
|---|---:|
| Kolkata | 5,620,544 |
| Bankura | 5,023,349 |
| Delhi | 3,566,653 |
| Mumbai | 3,235,883 |
| Pune | 2,261,115 |
| Bangalore | 1,670,981 |
| Chennai | 900,449 |
| Hyderabad | 436,394 |

**Insight:** Kolkata generates the highest revenue, followed by Bankura.

**Recommendation:** Focus on high-performing cities while improving sales in other locations.

### Q10. Monthly Order Trends

| Month | Orders |
|---|---:|
| January 2025 | 92 |
| February 2025 | 84 |
| March 2025 | 93 |
| April 2025 | 90 |
| May 2025 | 93 |
| June 2025 | 90 |
| July 2025 | 93 |
| August 2025 | 81 |
| September 2025 | 60 |
| October 2025 | 62 |
| November 2025 | 60 |
| December 2025 | 62 |
| January 2026 | 26 |
| February 2026 | 14 |

**Insight:** March, May and July 2025 recorded the highest monthly order volume, with 93 orders each.

**Recommendation:** Analyse successful sales periods to improve future order volumes.

## 4. Conclusion

The ShopLens project demonstrates how SQL can be used to analyse an online shopping database and generate meaningful business insights.

The project covers customer spending, product performance, category-wise revenue, order status, repeat customers, average order value, city-wise sales and monthly order trends.

The analysis can help businesses make better decisions about inventory, customer retention, sales strategies and order management.

## 5. Tools Used

- SQLite
- DB Browser for SQLite
- SQL
- Python
- GitHub
- diagrams.net