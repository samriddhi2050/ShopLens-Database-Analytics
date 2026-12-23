
import sqlite3
import random
from datetime import date, timedelta

# Connect to your existing database
import os
import sqlite3

# Open the database from the same folder as this Python file
db_path = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "shoplens.db"
)

conn = sqlite3.connect(db_path)

print("Connected database:", db_path)
cursor = conn.cursor()

cursor.execute("""
SELECT name
FROM sqlite_master
WHERE type = 'table'
""")

print("Available tables:")

for table in cursor.fetchall():
    print(table[0])
conn.execute("PRAGMA foreign_keys = ON")

cursor = conn.cursor()

# Get existing customers
cursor.execute("SELECT customer_id FROM customers")
customers = [row[0] for row in cursor.fetchall()]

# Get existing products and their prices
cursor.execute("SELECT product_id, price FROM products")
products = cursor.fetchall()

# Check existing order count
cursor.execute("SELECT COUNT(*) FROM orders")
existing_orders = cursor.fetchone()[0]

# Generate enough orders to reach 1000
required_orders = max(0, 1000 - existing_orders)

if not customers or not products:
    raise Exception("Customers or products table is empty.")

if required_orders == 0:
    print("Your database already contains 1000 or more orders.")
else:
    statuses = ["Delivered", "Pending", "Shipped", "Cancelled"]

    start_date = date(2025, 1, 1)

    for i in range(required_orders):

        customer_id = random.choice(customers)

        random_date = start_date + timedelta(
            days=random.randint(0, 729)
        )

        order_date = random_date.strftime("%Y-%m-%d")
        status = random.choice(statuses)

        # Insert order
        cursor.execute("""
            INSERT INTO orders
            (customer_id, order_date, status)
            VALUES (?, ?, ?)
        """, (customer_id, order_date, status))

        order_id = cursor.lastrowid

        # Select 1 to 4 different products
        number_of_items = random.randint(
            1, min(4, len(products))
        )

        selected_products = random.sample(
            products, number_of_items
        )

        for product_id, price in selected_products:

            quantity = random.randint(1, 4)

            cursor.execute("""
                INSERT INTO order_items
                (order_id, product_id, quantity, unit_price)
                VALUES (?, ?, ?, ?)
            """, (order_id, product_id, quantity, price))

    conn.commit()

    print(required_orders, "orders generated successfully.")

# Verify final count
cursor.execute("SELECT COUNT(*) FROM orders")
print("Total orders:", cursor.fetchone()[0])

conn.close()
