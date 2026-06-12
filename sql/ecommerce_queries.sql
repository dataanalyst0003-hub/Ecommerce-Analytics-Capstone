-- 1: Total Revenue

SELECT 
ROUND(SUM(payment_value),2) AS total_revanue
FROM payments;


-- 2: Total Orders

SELECT
COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- 3: Revenue by Payment Type

SELECT
payment_type,
ROUND(SUM(payment_value),2) AS revenue
FROM payments
GROUP BY payment_type
ORDER BY revenue DESC;


-- 4: Orders by Status

SELECT 
order_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- 5: Top 10 Cities by Customers

SELECT 
customer_city,
COUNT(*) AS customers
FROM customers
GROUP BY customer_city
ORDER BY customers DESC
LIMIT 10;


-- 6: Top 10 States by Customers

SELECT
customer_state,
COUNT(*) AS customers
FROM customers
GROUP BY customer_state
ORDER BY customers DESC
LIMIT 10;


-- 7: Average Order Value

SELECT 
ROUND(AVG(payment_value),2) AS avg_order_value
FROM payments;

-- 8: Monthly Revenue Trend

SELECT 
DATE_TRUNC('month',o.order_purchase_timestamp) AS month,
ROUND(SUM(p.payment_value),2) AS revenue
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;

-- 9: Top 10 Products by Revenue

SELECT
oi.product_id,
ROUND(SUM(p.payment_value),2) AS revenue
FROM order_items oi
JOIN payments p
ON oi.order_id = p.order_id
GROUP BY oi.product_id
ORDER BY revenue DESC
LIMIT 10;

-- 10: Revenue by State
SELECT
c.customer_state,
ROUND(SUM(p.payment_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC;
























































































