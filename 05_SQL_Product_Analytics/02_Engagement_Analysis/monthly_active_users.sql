

-- Monthly Active Users (MAU)

SELECT
    YEAR(event_timestamp) AS activity_year,
    MONTH(event_timestamp) AS activity_month,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM dbo.fct_product_events
GROUP BY
    YEAR(event_timestamp),
    MONTH(event_timestamp)
ORDER BY
    activity_year,
    activity_month;