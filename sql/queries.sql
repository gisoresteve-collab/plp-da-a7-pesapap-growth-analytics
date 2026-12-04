-- =====================================================
-- PESAPAP GROWTH ANALYTICS
-- SQL BUSINESS QUESTIONS AND DATA VALIDATION
-- =====================================================

-- DATA VALIDATION:
-- How many transactions occurred before the customer's signup date?
-- These records have an impossible chronology and should be flagged.

SELECT
    COUNT(*) AS invalid_transaction_count,
    COUNT(DISTINCT t.user_id) AS affected_users,
    ROUND(SUM(t.amount), 2) AS invalid_transaction_value
FROM transactions AS t
INNER JOIN users AS u
    ON t.user_id = u.user_id
WHERE DATE(t.txn_date) < DATE(u.signup_date);

-- QUESTION (a):
-- Which ten transactions have the highest transaction amounts?

SELECT
    txn_id,
    user_id,
    txn_date,
    product,
    amount
FROM transactions
ORDER BY amount DESC
LIMIT 10;

-- QUESTION (b):
-- What are the total revenue, transaction count,
-- and average transaction value for each product?

SELECT
    product,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_revenue_kes,
    ROUND(AVG(amount), 2) AS average_transaction_value_kes
FROM transactions
GROUP BY product
ORDER BY total_revenue_kes DESC;


-- QUESTION (c):
-- Which products have more than 200 transactions?

SELECT
    product,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_revenue_kes
FROM transactions
GROUP BY product
HAVING COUNT(*) > 200
ORDER BY transaction_count DESC;


-- QUESTION (d):
-- How do counties rank by total transaction revenue?

SELECT
    u.county,
    COUNT(t.txn_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_revenue_kes,
    RANK() OVER (ORDER BY SUM(t.amount) DESC) AS revenue_rank
FROM users AS u
INNER JOIN transactions AS t
    ON u.user_id = t.user_id
GROUP BY u.county
ORDER BY revenue_rank;


-- QUESTION (e):
-- How many users registered through each acquisition channel?

SELECT
    acquisition_channel,
    COUNT(*) AS registered_users
FROM users
GROUP BY acquisition_channel
ORDER BY registered_users DESC;


-- QUESTION (f):
-- How are transactions distributed across transaction-size bands?
-- Bands: Small <= 1000 KES, Medium > 1000 and <= 5000 KES,
-- Large > 5000 KES.

SELECT
    CASE
        WHEN amount <= 1000 THEN 'Small'
        WHEN amount <= 5000 THEN 'Medium'
        ELSE 'Large'
    END AS transaction_size,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_value_kes
FROM transactions
GROUP BY
    CASE
        WHEN amount <= 1000 THEN 'Small'
        WHEN amount <= 5000 THEN 'Medium'
        ELSE 'Large'
    END
ORDER BY
    CASE transaction_size
        WHEN 'Small' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'Large' THEN 3
    END;


-- QUESTION (g):
-- How does monthly transaction revenue change over time?
-- Use a CTE, CASE WHEN and LAG to compare monthly revenue.

WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', txn_date) AS month,
        SUM(amount) AS revenue
    FROM transactions
    GROUP BY strftime('%Y-%m', txn_date)
),
monthly_comparison AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue_kes,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue_kes,
    ROUND(
        100.0 * (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0), 2
    ) AS month_on_month_change_pct,
    CASE
        WHEN previous_month_revenue IS NULL THEN 'First month'
        WHEN revenue > previous_month_revenue THEN 'Growth'
        WHEN revenue < previous_month_revenue THEN 'Decline'
        ELSE 'No change'
    END AS revenue_trend
FROM monthly_comparison
ORDER BY month;


-- QUESTION (h):
-- How does monthly transaction volume change over time?
-- Use a CTE, CASE WHEN and LAG to classify the monthly trend.

WITH monthly_volume AS (
    SELECT
        strftime('%Y-%m', txn_date) AS month,
        COUNT(*) AS transaction_count
    FROM transactions
    GROUP BY strftime('%Y-%m', txn_date)
),
volume_comparison AS (
    SELECT
        month,
        transaction_count,
        LAG(transaction_count) OVER (ORDER BY month)
            AS previous_month_transactions
    FROM monthly_volume
)
SELECT
    month,
    transaction_count,
    previous_month_transactions,
    transaction_count - previous_month_transactions
        AS transaction_count_change,
    CASE
        WHEN previous_month_transactions IS NULL THEN 'First month'
        WHEN transaction_count > previous_month_transactions THEN 'Growth'
        WHEN transaction_count < previous_month_transactions THEN 'Decline'
        ELSE 'No change'
    END AS volume_trend
FROM volume_comparison
ORDER BY month;
