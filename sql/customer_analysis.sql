-- Question 1:
-- How many unique customers are there?

SELECT
    COUNT(DISTINCT customer_unique_id) AS total_unique_customers
FROM gold.dim_customers;

-- Question 2:
-- How many customers placed more than one order?

SELECT
    COUNT(*) AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) / (SELECT COUNT(DISTINCT customer_unique_id)
                            FROM gold.dim_customers),
        2
    ) AS repeat_customer_rate
FROM (
    SELECT
        c.customer_unique_id
    FROM gold.fact_orders f
    JOIN gold.dim_customers c
        ON f.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(DISTINCT f.order_id) > 1
) AS repeat_customer_list;

-- Question 3:
-- How many orders does the average unique customer place?

SELECT
    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    ROUND(
        1.0 * COUNT(DISTINCT f.order_id)
        / COUNT(DISTINCT c.customer_unique_id),
        2
    ) AS average_orders_per_customer
FROM gold.fact_orders f
JOIN gold.dim_customers c
    ON f.customer_id = c.customer_id;

-- Question 4:
-- Which customer states have the largest customer bases?

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM gold.dim_customers
GROUP BY customer_state
ORDER BY unique_customers DESC;

-- Question 5:
-- Which states have the highest number of orders relative to their customer base?

SELECT
    c.customer_state,
    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(
        COUNT(DISTINCT f.order_id)::numeric
        / NULLIF(COUNT(DISTINCT c.customer_unique_id), 0),
        2
    ) AS orders_per_customer
FROM gold.fact_orders f
JOIN gold.dim_customers c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY orders_per_customer DESC;