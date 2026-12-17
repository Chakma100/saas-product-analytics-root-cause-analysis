
-- Overall User Retention Analysis

WITH user_first_activity AS (
    SELECT
        user_id,
        MIN(CAST(event_timestamp AS DATE)) AS first_activity_date
    FROM dbo.fct_product_events
    GROUP BY user_id
),
user_last_activity AS (
    SELECT
        user_id,
        MAX(CAST(event_timestamp AS DATE)) AS last_activity_date
    FROM dbo.fct_product_events
    GROUP BY user_id
)
SELECT
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT f.user_id) AS users_with_activity,
    COUNT(DISTINCT CASE
        WHEN l.last_activity_date > f.first_activity_date
        THEN u.user_id
    END) AS users_who_returned,
    CAST(
        COUNT(DISTINCT CASE
            WHEN l.last_activity_date > f.first_activity_date
            THEN u.user_id
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0)
        AS DECIMAL(10,2)
    ) AS overall_return_rate
FROM dbo.dim_users u
LEFT JOIN user_first_activity f
    ON u.user_id = f.user_id
LEFT JOIN user_last_activity l
    ON u.user_id = l.user_id;
