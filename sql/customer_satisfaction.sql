-- Question 1:
-- What is the average customer review score?

SELECT
    ROUND(AVG(review_score)::numeric, 2) AS average_review_score
FROM gold.fact_orders
WHERE review_score IS NOT NULL;

-- Question 2:
-- What percentage of reviews are positive and negative?

SELECT
    ROUND(
        100.0 * COUNT(CASE WHEN review_score >= 4 THEN 1 END)
        / COUNT(review_score),
        2
    ) AS positive_review_rate,

    ROUND(
        100.0 * COUNT(CASE WHEN review_score <= 2 THEN 1 END)
        / COUNT(review_score),
        2
    ) AS negative_review_rate,

    ROUND(
        100.0 * COUNT(CASE WHEN review_score = 3 THEN 1 END)
        / COUNT(review_score),
        2
    ) AS neutral_review_rate

FROM gold.fact_orders
WHERE review_score IS NOT NULL;

-- Question 3:
-- Which cities have the highest number of customers?

SELECT
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM gold.dim_customers
GROUP BY customer_city
ORDER BY unique_customers DESC;

-- Question 4:
-- How does customer satisfaction vary based on delivery performance?

SELECT
    CASE
        WHEN is_late_delivery = 1 THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    COUNT(review_score) AS total_reviews,
    ROUND(AVG(review_score)::numeric, 2) AS average_review_score
FROM gold.fact_orders
WHERE review_score IS NOT NULL
GROUP BY
    CASE
        WHEN is_late_delivery = 1 THEN 'Late'
        ELSE 'On Time'
    END
ORDER BY average_review_score DESC;

-- Question 5:
-- Is there a relationship between delivery delays and customer review scores?

SELECT
    ROUND(
        CORR(delay_days, review_score)::numeric,
        3
    ) AS delay_review_correlation
FROM gold.fact_orders
WHERE review_score IS NOT NULL
  AND delay_days > 0;