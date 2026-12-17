

-- Monthly Cohort Retention Matrix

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
        uc.cohort_month,
        DATEDIFF(
            MONTH,
            uc.cohort_month,
            ua.activity_month
        ) AS month_number,
        uc.user_id
    FROM user_cohorts uc
    INNER JOIN user_activity ua
        ON uc.user_id = ua.user_id
    WHERE ua.activity_month >= uc.cohort_month
),

cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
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
),

retention_rates AS (
    SELECT
        rc.cohort_month,
        cs.cohort_size,
        rc.month_number,
        CAST(
            rc.retained_users * 100.0 /
            cs.cohort_size
            AS DECIMAL(5,2)
        ) AS retention_rate
    FROM retention_counts rc
    INNER JOIN cohort_sizes cs
        ON rc.cohort_month = cs.cohort_month
)

SELECT
    cohort_month,
    cohort_size,

    [0] AS Month_0,
    [1] AS Month_1,
    [2] AS Month_2,
    [3] AS Month_3,
    [4] AS Month_4,
    [5] AS Month_5,
    [6] AS Month_6,
    [7] AS Month_7,
    [8] AS Month_8,
    [9] AS Month_9,
    [10] AS Month_10,
    [11] AS Month_11,
    [12] AS Month_12

FROM retention_rates

PIVOT (
    MAX(retention_rate)
    FOR month_number IN (
        [0], [1], [2], [3], [4],
        [5], [6], [7], [8], [9],
        [10], [11], [12]
    )
) AS cohort_matrix

ORDER BY cohort_month;
