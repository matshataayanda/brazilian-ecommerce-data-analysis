-- Question 1:
-- How has the number of orders changed over time?

SELECT
    DATE_TRUNC('month', purchase_ts) AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM gold.fact_orders
GROUP BY DATE_TRUNC('month', purchase_ts)
ORDER BY order_month;

-- Question 2:
-- What are the busiest periods for order activity?

SELECT
    DATE_TRUNC('month', purchase_ts) AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM gold.fact_orders
GROUP BY DATE_TRUNC('month', purchase_ts)
ORDER BY total_orders DESC;

-- Question 3:
-- How many orders does each unique customer place?

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM gold.fact_orders f
JOIN gold.dim_customers c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC;

-- Question 4:
-- How does order activity vary across customer states?

SELECT
    c.customer_state,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM gold.fact_orders f
JOIN gold.dim_customers c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;

--- Question 5:
-- What proportion of orders have been successfully delivered?

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT CASE
        WHEN delivered_ts IS NOT NULL THEN order_id
    END) AS delivered_orders,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN delivered_ts IS NOT NULL THEN order_id
        END)
        / COUNT(DISTINCT order_id),
        2
    ) AS delivery_completion_rate
FROM gold.fact_orders;