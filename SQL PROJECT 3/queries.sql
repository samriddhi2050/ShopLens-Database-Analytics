PRAGMA foreign_keys = OFF;


CREATE TABLE orders_new (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    status TEXT NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

INSERT INTO orders_new
(order_id, customer_id, order_date, status)
SELECT
    order_id,
    customer_id,
    order_date,
    status
FROM orders;

DROP TABLE orders;

ALTER TABLE orders_new RENAME TO orders;

PRAGMA foreign_keys = ON;

PRAGMA table_info(orders);

PRAGMA foreign_key_check;


SELECT * FROM order_items LIMIT 10;


SELECT
    order_id,
    product_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;


SELECT rowid, *
FROM order_items
WHERE order_id = 1
AND product_id = 5;


DELETE FROM order_items
WHERE rowid = (
    SELECT MAX(rowid)
    FROM order_items
    WHERE order_id = 1
    AND product_id = 5
);



SELECT
    order_id,
    product_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;


SELECT COUNT(*) AS total_orders
FROM orders;


SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_products FROM products;


SELECT MAX(order_id) AS last_order_id
FROM orders;


SELECT COUNT(*) AS total_orders
FROM orders;



DROP TABLE IF EXISTS temp.numbers;

CREATE TEMP TABLE numbers AS

WITH RECURSIVE seq(n) AS (
    SELECT 1

    UNION ALL

    SELECT n + 1
    FROM seq
    WHERE n < 960
)

SELECT n FROM seq;


SELECT COUNT(*) FROM numbers;


SELECT * FROM temp.numbers LIMIT 5;

PRAGMA table_info(numbers);


SELECT * FROM temp.numbers LIMIT 5;


SELECT COUNT(*) AS total_orders
FROM orders;

SELECT
    COUNT(*) AS total_orders,
    MIN(order_id) AS first_order_id,
    MAX(order_id) AS last_order_id
FROM orders;


SELECT COUNT(*) AS extra_orders
FROM orders
WHERE order_id > 1000;



SELECT COUNT(*) AS extra_order_items
FROM order_items
WHERE order_id > 1000;


DELETE FROM order_items
WHERE order_id > 1000;

DELETE FROM orders
WHERE order_id > 1000;



SELECT COUNT(*) AS total_orders
FROM orders;


SELECT
    MIN(order_id) AS first_id,
    MAX(order_id) AS last_id,
    COUNT(*) AS total_orders
FROM orders;


SELECT COUNT(*) AS total_order_items
FROM order_items;


SELECT COUNT(*) AS order_items_count
FROM order_items
WHERE order_id BETWEEN 1 AND 1000;


SELECT
    order_id,
    product_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;


SELECT COUNT(*) AS total_products
FROM products;


INSERT INTO order_items
(order_id, product_id, quantity, unit_price)

SELECT
    o.order_id,
    p.product_id,
    ((o.order_id + n.num) % 4) + 1,
    p.price

FROM orders o

CROSS JOIN (
    SELECT 1 AS num
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
) n

JOIN products p
    ON p.product_id = (
        ((o.order_id + n.num - 1) % 20) + 1
    )

WHERE n.num <= ((o.order_id % 4) + 1);



SELECT COUNT(*) AS total_order_items
FROM order_items;


SELECT *
FROM order_items
LIMIT 10;


SELECT
    order_id,
    product_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;



SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS orders_with_items
FROM order_items;



SELECT *
FROM customers
WHERE name IS NULL
   OR email IS NULL
   OR city IS NULL;
   
   
SELECT *
FROM products
WHERE price IS NULL OR price <= 0;


SELECT *
FROM order_items
WHERE quantity IS NULL OR quantity <= 0;


SELECT *
FROM orders
WHERE order_date IS NULL
   OR date(order_date) IS NULL;
   
   

   
   
   WITH customer_spending AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.customer_id
)

SELECT
    c.customer_id,
    c.name,
    cs.total_spending
FROM customers c
JOIN customer_spending cs
    ON c.customer_id = cs.customer_id
ORDER BY cs.total_spending DESC;




SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue

FROM products p

JOIN order_items oi
    ON p.product_id = oi.product_id

JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.status != 'Cancelled'

GROUP BY p.product_id, p.product_name, p.category

HAVING SUM(oi.quantity * oi.unit_price) >
(
    SELECT AVG(category_revenue)
    FROM (
        SELECT
            p2.product_id,
            SUM(oi2.quantity * oi2.unit_price) AS category_revenue
        FROM products p2
        JOIN order_items oi2
            ON p2.product_id = oi2.product_id
        JOIN orders o2
            ON oi2.order_id = o2.order_id
        WHERE o2.status != 'Cancelled'
          AND p2.category = p.category
        GROUP BY p2.product_id
    )
);




CREATE VIEW IF NOT EXISTS monthly_revenue AS
SELECT
    strftime('%Y-%m', o.order_date) AS month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY strftime('%Y-%m', o.order_date);



SELECT * FROM monthly_revenue;



CREATE VIEW IF NOT EXISTS customer_summary AS
SELECT
    c.customer_id,
    c.name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(
        SUM(
            CASE
                WHEN o.status != 'Cancelled'
                THEN oi.quantity * oi.unit_price
                ELSE 0
            END
        ), 0
    ) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;


SELECT * FROM customer_summary;


EXPLAIN QUERY PLAN
SELECT *
FROM orders
WHERE order_date = '2025-01-10';


CREATE INDEX IF NOT EXISTS idx_orders_order_date
ON orders(order_date);

PRAGMA index_list('orders');


PRAGMA table_info(orders);


CREATE INDEX idx_orders_date
ON orders(order_date);


SELECT name, sql
FROM sqlite_master
WHERE type = 'table';



SELECT COUNT(*) AS total_orders
FROM orders_new;


SELECT name
FROM sqlite_master
WHERE type = 'table';

SELECT name
FROM sqlite_master
WHERE type = 'table';



SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;



SELECT
    COUNT(*) AS total_orders,
    MIN(order_id) AS first_order,
    MAX(order_id) AS last_order
FROM orders;







-- ==========================================
-- ShopLens - Week 3 SQL Analytics
-- ==========================================

-- 1. Check duplicate order items
SELECT
    order_id,
    product_id,
    quantity,
    unit_price,
    COUNT(*) AS copies
FROM order_items
GROUP BY order_id, product_id, quantity, unit_price
HAVING COUNT(*) > 1;

-- 2. Verify order item records
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id || '-' || product_id)
        AS unique_order_products
FROM order_items;

-- 3. Common Table Expression (CTE)
WITH customer_spending AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.customer_id
)
SELECT
    c.customer_id,
    c.name,
    cs.total_spending
FROM customers c
JOIN customer_spending cs
    ON c.customer_id = cs.customer_id
ORDER BY cs.total_spending DESC;

-- 4. Subquery: Product revenue analysis
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name, p.category
HAVING SUM(oi.quantity * oi.unit_price) >
(
    SELECT AVG(category_revenue)
    FROM (
        SELECT
            p2.product_id,
            SUM(oi2.quantity * oi2.unit_price)
                AS category_revenue
        FROM products p2
        JOIN order_items oi2 ON p2.product_id = oi2.product_id
        JOIN orders o2 ON oi2.order_id = o2.order_id
        WHERE o2.status != 'Cancelled'
          AND p2.category = p.category
        GROUP BY p2.product_id
    )
);

-- 5. Monthly revenue view
CREATE VIEW IF NOT EXISTS monthly_revenue AS
SELECT
    strftime('%Y-%m', o.order_date) AS month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY strftime('%Y-%m', o.order_date);

-- 6. Customer summary view
CREATE VIEW IF NOT EXISTS customer_summary AS
SELECT
    c.customer_id,
    c.name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(
        SUM(
            CASE
                WHEN o.status != 'Cancelled'
                THEN oi.quantity * oi.unit_price
                ELSE 0
            END
        ), 0
    ) AS total_spending
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;

-- 7. Create an index on order date
CREATE INDEX IF NOT EXISTS idx_orders_order_date
ON orders(order_date);

-- 8. Verify the index
PRAGMA index_list('orders');

-- 9. Check foreign key integrity
PRAGMA foreign_key_check;

-- 10. Final table counts
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM order_items) AS total_order_items;
