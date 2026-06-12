

-- Create Business View

CREATE OR REPLACE VIEW order_summary AS
SELECT
    o.order_id,
    o.order_purchase_timestamp,
    c.customer_city,
    c.customer_state,
    p.payment_value
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN payments p
ON o.order_id = p.order_id;

-- test it
SELECT *
FROM order_summary
LIMIT 10;


-- Top Revenue States

WITH state_revenue AS 
(
	SELECT 
			c.customer_state,
			SUM(p.payment_value)AS revenue
	FROM customers AS c
	JOIN orders AS o
		ON c.customer_id = o.customer_id
		JOIN  payments AS p
		ON o.order_id = p.order_id
		GROUP BY c.customer_state
	
)

SELECT *
FROM state_revenue
ORDER BY revenue DESC
LIMIT 10;


-- ROW_NUMBER()
-- Rank customers by spending.


WITH customer_spending AS
(
    SELECT
        c.customer_id,
        ROUND(SUM(p.payment_value),2) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_id
)

SELECT
    customer_id,
    total_spent,
    ROW_NUMBER() OVER(ORDER BY total_spent DESC) AS customer_rank
FROM customer_spending;


-- RANK()

WITH customer_spending AS
(
    SELECT
        c.customer_id,
        ROUND(SUM(p.payment_value),2) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_id
)

SELECT
    customer_id,
    total_spent,
    RANK() OVER(ORDER BY total_spent DESC) AS customer_rank
FROM customer_spending;




-- DENSE_RANK()

WITH customer_spending AS
(
    SELECT
        c.customer_id,
        ROUND(SUM(p.payment_value),2) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_id
)

SELECT
    customer_id,
    total_spent,
    DENSE_RANK() OVER(ORDER BY total_spent DESC) AS customer_rank
FROM customer_spending;


-- Running Revenue


WITH monthly_revenue AS
(
    SELECT
        DATE_TRUNC('month',o.order_purchase_timestamp) AS month,
        SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY month
)

SELECT
    month,
    revenue,
    SUM(revenue) OVER(
        ORDER BY month
    ) AS running_revenue
FROM monthly_revenue;


-- LAG()
-- Compare month with previous month.

WITH monthly_revenue AS
(
    SELECT
        DATE_TRUNC('month',o.order_purchase_timestamp) AS month,
        SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY month
)

SELECT
    month,
    revenue,
    LAG(revenue) OVER(
        ORDER BY month
    ) AS previous_month
FROM monthly_revenue;


-- Revenue Growth %

WITH monthly_revenue AS
(
    SELECT
        DATE_TRUNC('month',o.order_purchase_timestamp) AS month,
        SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY month
)

SELECT
    month,
    revenue,
    ROUND(
        (
            revenue -
            LAG(revenue) OVER(ORDER BY month)
        )
        /
        LAG(revenue) OVER(ORDER BY month)
        * 100
    ,2) AS growth_percent
FROM monthly_revenue;


-- Top 5 Customers

WITH customer_spending AS
(
    SELECT
        c.customer_id,
        SUM(p.payment_value) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_id
)

SELECT *
FROM customer_spending
ORDER BY total_spent DESC
LIMIT 5;


-- Top 5 States by Revenue


WITH state_revenue AS
(
    SELECT
        c.customer_state,
        SUM(p.payment_value) AS revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_state
)

SELECT *
FROM state_revenue
ORDER BY revenue DESC
LIMIT 5;












































