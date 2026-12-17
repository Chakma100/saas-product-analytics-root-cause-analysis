

-- Overall Engagement Analysis Summary

WITH user_metrics AS (
    SELECT
        COUNT(DISTINCT user_id) AS total_active_users,
        COUNT(*) AS total_events,
        CAST(
            COUNT(*) * 1.0 /
            NULLIF(COUNT(DISTINCT user_id), 0)
            AS DECIMAL(18,2)
        ) AS avg_events_per_user
    FROM dbo.fct_product_events
),
daily_activity AS (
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
),
monthly_stickiness AS (
    SELECT
        AVG(
            d.average_dau * 100.0 /
            NULLIF(m.mau, 0)
        ) AS avg_stickiness_percentage
    FROM monthly_mau m
    JOIN monthly_dau d
        ON m.activity_year = d.activity_year
        AND m.activity_month = d.activity_month
)
SELECT
    u.total_active_users,
    u.total_events,
    u.avg_events_per_user,
    ROUND(s.avg_stickiness_percentage, 2)
        AS avg_stickiness_percentage
FROM user_metrics u
CROSS JOIN monthly_stickiness s;
