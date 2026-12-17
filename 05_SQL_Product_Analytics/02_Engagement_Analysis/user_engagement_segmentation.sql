
-- User Engagement Segmentation

WITH user_activity AS (
    SELECT
        user_id,
        COUNT(*) AS total_events
    FROM dbo.fct_product_events
    GROUP BY user_id
)
SELECT
    CASE
        WHEN total_events >= 20 THEN 'High Engagement'
        WHEN total_events >= 10 THEN 'Medium Engagement'
        ELSE 'Low Engagement'
    END AS engagement_segment,
    COUNT(*) AS total_users,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS user_percentage
FROM user_activity
GROUP BY
    CASE
        WHEN total_events >= 20 THEN 'High Engagement'
        WHEN total_events >= 10 THEN 'Medium Engagement'
        ELSE 'Low Engagement'
    END
ORDER BY total_users DESC;
