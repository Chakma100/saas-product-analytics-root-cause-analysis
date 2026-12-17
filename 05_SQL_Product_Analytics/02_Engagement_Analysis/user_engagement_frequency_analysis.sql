
-- User Engagement Frequency Analysis

SELECT
    COUNT(DISTINCT user_id) AS total_users,
    COUNT(*) AS total_events,
    CAST(
        COUNT(*) * 1.0 /
        NULLIF(COUNT(DISTINCT user_id), 0)
        AS DECIMAL(18,2)
    ) AS avg_events_per_user,
    MIN(event_timestamp) AS first_event_date,
    MAX(event_timestamp) AS last_event_date
FROM dbo.fct_product_events;
