

-- Subscription Status Analysis

SELECT
    SUBSCRIPTION_STATUS,

    COUNT(*) AS total_subscriptions,

    COUNT(DISTINCT USER_ID) AS unique_users,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS subscription_percentage,

    SUM(CASE
        WHEN IS_ACTIVE_SUBSCRIPTION = 1 THEN 1
        ELSE 0
    END) AS active_subscriptions,

    SUM(CASE
        WHEN IS_ACTIVE_SUBSCRIPTION = 0 THEN 1
        ELSE 0
    END) AS inactive_subscriptions

FROM dbo.fct_subscriptions

GROUP BY
    SUBSCRIPTION_STATUS

ORDER BY
    total_subscriptions DESC;
