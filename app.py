
import streamlit as st
import sqlite3
import pandas as pd
from pathlib import Path

st.set_page_config(
    page_title="ShopLens Sales Dashboard",
    page_icon="🛍️",
    layout="wide"
)

st.title("🛍️ ShopLens Sales Analytics Dashboard")
st.caption("Online Shopping Database Management System")

DB_PATH = Path(__file__).parent / "shoplens_final.db"

if not DB_PATH.exists():
    st.error("Database file shoplens_final.db was not found.")
    st.stop()

conn = sqlite3.connect(DB_PATH)

# Key performance indicators
total_customers = pd.read_sql_query(
    "SELECT COUNT(*) AS total FROM customers", conn
).iloc[0]["total"]

total_products = pd.read_sql_query(
    "SELECT COUNT(*) AS total FROM products", conn
).iloc[0]["total"]

total_orders = pd.read_sql_query(
    "SELECT COUNT(*) AS total FROM orders", conn
).iloc[0]["total"]

total_revenue = pd.read_sql_query("""
    SELECT COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
""", conn).iloc[0]["revenue"]

col1, col2, col3, col4 = st.columns(4)

col1.metric("Total Customers", f"{total_customers:,}")
col2.metric("Total Products", f"{total_products:,}")
col3.metric("Total Orders", f"{total_orders:,}")
col4.metric("Total Revenue", f"₹{total_revenue:,.2f}")

st.divider()

# Category-wise revenue
st.subheader("📊 Category-wise Revenue")

category_data = pd.read_sql_query("""
    SELECT p.category,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY p.category
    ORDER BY revenue DESC
""", conn)

st.bar_chart(category_data, x="category", y="revenue")

# Top products
st.subheader("🏆 Top 5 Products by Revenue")

top_products = pd.read_sql_query("""
    SELECT p.product_name,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY p.product_id, p.product_name
    ORDER BY revenue DESC
    LIMIT 5
""", conn)

st.dataframe(top_products, use_container_width=True)

# Order status
st.subheader("📦 Order Status Analysis")

status_data = pd.read_sql_query("""
    SELECT status, COUNT(*) AS total_orders
    FROM orders
    GROUP BY status
    ORDER BY total_orders DESC
""", conn)

st.bar_chart(status_data, x="status", y="total_orders")

# Monthly order trends
st.subheader("📅 Monthly Order Trends")

monthly_data = pd.read_sql_query("""
    SELECT strftime('%Y-%m', order_date) AS month,
           COUNT(*) AS total_orders
    FROM orders
    GROUP BY month
    ORDER BY month
""", conn)

st.line_chart(monthly_data, x="month", y="total_orders")

# City-wise revenue
st.subheader("🌍 City-wise Sales")

city_data = pd.read_sql_query("""
    SELECT c.city,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.city
    ORDER BY revenue DESC
""", conn)

st.bar_chart(city_data, x="city", y="revenue")

conn.close()

st.success("ShopLens dashboard loaded successfully!")
st.caption("Developed using Python, Streamlit, Pandas and SQLite.")
