-- View: delivered sales only
CREATE VIEW sales AS
SELECT o.order_id, o.customer_id, o.order_date, p.name AS product,
       p.category, oi.quantity, oi.quantity * p.price AS amount
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- Q1. Total revenue, orders, average order value
SELECT SUM(amount) AS revenue, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(amount) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM sales;

-- Q2. Revenue by category
SELECT category, SUM(amount) AS revenue
FROM sales GROUP BY category ORDER BY revenue DESC;

-- Q3. Top 3 customers
SELECT c.name, c.city, SUM(s.amount) AS total_spent
FROM sales s JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC LIMIT 3;

-- Q4. Monthly revenue with growth (CTE + LAG)
WITH monthly AS (
    SELECT SUBSTR(CAST(order_date AS TEXT), 1, 7) AS month, SUM(amount) AS revenue
    FROM sales GROUP BY 1
)
SELECT month, revenue,
       revenue - LAG(revenue) OVER (ORDER BY month) AS change_from_prev
FROM monthly ORDER BY month;

-- Q5. Best product in each category (RANK)
WITH ranked AS (
    SELECT category, product, SUM(amount) AS revenue,
           RANK() OVER (PARTITION BY category ORDER BY SUM(amount) DESC) AS rnk
    FROM sales GROUP BY category, product
)
SELECT category, product, revenue FROM ranked WHERE rnk = 1;

-- Q6. Repeat customers
SELECT c.name, COUNT(DISTINCT s.order_id) AS orders
FROM sales s JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(DISTINCT s.order_id) > 1;

-- Q7. Customers with no delivered orders
SELECT c.name FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.order_id IS NULL;

-- Q8. Cancellation rate (%)
SELECT ROUND(100.0 * SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS cancel_rate
FROM orders;
