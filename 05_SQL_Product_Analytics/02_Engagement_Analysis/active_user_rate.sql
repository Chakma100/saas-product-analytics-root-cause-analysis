
-- Active User Rate

SELECT
    COUNT(DISTINCT e.user_id) AS active_users,
    COUNT(DISTINCT u.user_id) AS total_users,

    ROUND(
        COUNT(DISTINCT e.user_id) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS active_user_rate
FROM dbo.dim_users u
LEFT JOIN dbo.fct_product_events e
    ON u.user_id = e.user_id;