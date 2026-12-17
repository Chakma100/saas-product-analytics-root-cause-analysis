

-- Engagement Analysis by User Type

SELECT
    u.user_type,
    COUNT(DISTINCT e.user_id) AS total_active_users,
    COUNT(*) AS total_events,
    CAST(
        COUNT(*) * 1.0 /
        NULLIF(COUNT(DISTINCT e.user_id), 0)
        AS DECIMAL(18,2)
    ) AS avg_events_per_user
FROM dbo.fct_product_events e
JOIN dbo.dim_users u
    ON e.user_id = u.user_id
GROUP BY
    u.user_type
ORDER BY
    avg_events_per_user DESC;
