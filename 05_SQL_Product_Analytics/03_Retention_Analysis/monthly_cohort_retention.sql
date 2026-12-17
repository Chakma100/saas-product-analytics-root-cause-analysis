
-- Monthly Cohort Retention Analysis

WITH user_cohorts AS (
    SELECT
        user_id,
        DATEFROMPARTS(
            YEAR(signup_date),
            MONTH(signup_date),
            1
        ) AS cohort_month
    FROM dbo.dim_users
),
user_activity AS (
    SELECT DISTINCT
        user_id,
        DATEFROMPARTS(
            YEAR(event_timestamp),
            MONTH(event_timestamp),
            1
        ) AS activity_month
    FROM dbo.fct_product_events
),
cohort_activity AS (
    SELECT
        c.user_id,
        c.cohort_month,
        a.activity_month,
        DATEDIFF(
            MONTH,
            c.cohort_month,
            a.activity_month
        ) AS month_number
    FROM user_cohorts c
    JOIN user_activity a
        ON c.user_id = a.user_id
    WHERE a.activity_month >= c.cohort_month
),
cohort_size AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT user_id) AS total_users
    FROM user_cohorts
    GROUP BY cohort_month
),
retention_counts AS (
    SELECT
        cohort_month,
        month_number,
        COUNT(DISTINCT user_id) AS retained_users
    FROM cohort_activity
    GROUP BY
        cohort_month,
        month_number
)
SELECT
    CONVERT(CHAR(7), s.cohort_month, 120) AS cohort_month,
    s.total_users,
    r.month_number,
    r.retained_users,
    CAST(
        r.retained_users * 100.0 /
        NULLIF(s.total_users, 0)
        AS DECIMAL(10,2)
    ) AS retention_rate
FROM cohort_size s
JOIN retention_counts r
    ON s.cohort_month = r.cohort_month
ORDER BY
    s.cohort_month,
    r.month_number;
