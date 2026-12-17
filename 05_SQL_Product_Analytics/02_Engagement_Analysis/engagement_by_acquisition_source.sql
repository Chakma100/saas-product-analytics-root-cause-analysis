

-- Engagement Analysis by Acquisition Source

SELECT
    u.acquisition_source,
    COUNT(DISTINCT e.user_id) AS active_users,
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
    u.acquisition_source
ORDER BY
    avg_events_per_user DESC;
