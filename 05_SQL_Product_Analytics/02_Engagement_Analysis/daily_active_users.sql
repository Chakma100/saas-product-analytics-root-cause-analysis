

-- Daily Active Users (DAU)

SELECT
    CAST(event_timestamp AS DATE) AS activity_date,
    COUNT(DISTINCT user_id) AS daily_active_users
FROM dbo.fct_product_events
GROUP BY CAST(event_timestamp AS DATE)
ORDER BY activity_date;