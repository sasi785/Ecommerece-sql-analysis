# E-commerce Sales Analysis (SQL)

Analysis of a small **sample (made-up) dataset** of an online store.

## Tables
- `customers` 1 → many `orders`
- `orders` 1 → many `order_items`
- `products` 1 → many `order_items`

## How to run (SQLite)
    sqlite3 shop.db < schema.sql
    sqlite3 shop.db < data.sql
    sqlite3 -header -column shop.db < queries.sql

## Business questions
1. Total revenue and average order value
2. Revenue by category
3. Top 3 customers
4. Monthly revenue trend
5. Best product per category
6. Repeat customers
7. Customers with no delivered orders
8. Cancellation rate

## Concepts used
JOINs, GROUP BY, HAVING, CASE, views, CTEs, window functions (LAG, RANK)
