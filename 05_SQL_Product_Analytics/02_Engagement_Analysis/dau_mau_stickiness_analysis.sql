

-- DAU/MAU Stickiness Analysis

WITH daily_activity AS (
    SELECT
        CAST(event_timestamp AS DATE) AS activity_date,
        COUNT(DISTINCT user_id) AS dau
    FROM dbo.fct_product_events
    GROUP BY CAST(event_timestamp AS DATE)
),
monthly_dau AS (
    SELECT
        YEAR(activity_date) AS activity_year,
        MONTH(activity_date) AS activity_month,
        AVG(CAST(dau AS DECIMAL(18,2))) AS average_dau
    FROM daily_activity
    GROUP BY
        YEAR(activity_date),
        MONTH(activity_date)
),
monthly_mau AS (
    SELECT
        YEAR(event_timestamp) AS activity_year,
        MONTH(event_timestamp) AS activity_month,
        COUNT(DISTINCT user_id) AS mau
    FROM dbo.fct_product_events
    GROUP BY
        YEAR(event_timestamp),
        MONTH(event_timestamp)
)
SELECT
    m.activity_year,
    m.activity_month,
    ROUND(d.average_dau, 2) AS average_dau,
    m.mau,
    ROUND(
        d.average_dau * 100.0 / NULLIF(m.mau, 0),
        2
    ) AS dau_mau_ratio_percentage
FROM monthly_mau m
JOIN monthly_dau d
    ON m.activity_year = d.activity_year
    AND m.activity_month = d.activity_month
ORDER BY
    m.activity_year,
    m.activity_month;
