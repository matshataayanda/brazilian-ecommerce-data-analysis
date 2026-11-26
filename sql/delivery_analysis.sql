-- Question 1:
-- What is the average delivery time for orders?

SELECT
    ROUND(AVG(delivery_time_days)::numeric, 2) AS average_delivery_time_days
FROM gold.fact_orders
WHERE delivery_time_days IS NOT NULL;

-- Question 2:
-- What percentage of orders were delivered late?

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT CASE
        WHEN is_late_delivery = 1 THEN order_id
    END) AS late_orders,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN is_late_delivery = 1 THEN order_id
        END)
        / COUNT(DISTINCT order_id),
        2
    ) AS late_delivery_rate
FROM gold.fact_orders;

-- Question 3:
-- Which states have the longest average delivery times?

SELECT
    c.customer_state,
    COUNT(f.order_id) AS total_orders,
    ROUND(AVG(f.delivery_time_days)::numeric, 2) AS average_delivery_time_days
FROM gold.fact_orders f
JOIN gold.dim_customers c
    ON f.customer_id = c.customer_id
WHERE f.delivery_time_days IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_time_days DESC;

-- Question 4:
-- How does actual delivery time compare with the estimated delivery time?

SELECT
    ROUND(AVG(delivery_time_days)::numeric, 2)
        AS average_actual_delivery_days,

    ROUND(
        (
            AVG(
                EXTRACT(EPOCH FROM (estimated_ts - purchase_ts)) / 86400
            )
        )::numeric,
        2
    ) AS average_estimated_delivery_days,

    ROUND(
        (
            AVG(delivery_time_days)
            -
            AVG(
                EXTRACT(EPOCH FROM (estimated_ts - purchase_ts)) / 86400
            )
        )::numeric,
        2
    ) AS average_difference_days

FROM gold.fact_orders
WHERE delivered_ts IS NOT NULL
  AND estimated_ts IS NOT NULL
  AND purchase_ts IS NOT NULL;

-- Question 5:
-- Which customer states have the highest late-delivery rates?

SELECT
    c.customer_state,
    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(DISTINCT CASE
        WHEN f.is_late_delivery = 1 THEN f.order_id
    END) AS late_orders,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN f.is_late_delivery = 1 THEN f.order_id
        END)
        / COUNT(DISTINCT f.order_id),
        2
    ) AS late_delivery_rate
FROM gold.fact_orders f
JOIN gold.dim_customers c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY late_delivery_rate DESC;