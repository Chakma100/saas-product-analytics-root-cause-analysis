

-- Subscription Plan Analysis

SELECT
    PLAN_NAME,

    COUNT(*) AS total_subscriptions,

    COUNT(DISTINCT USER_ID) AS unique_users,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS subscription_percentage,

    CAST(
        AVG(MONTHLY_PRICE)
        AS DECIMAL(10,2)
    ) AS average_monthly_price,

    CAST(
        MIN(MONTHLY_PRICE)
        AS DECIMAL(10,2)
    ) AS minimum_monthly_price,

    CAST(
        MAX(MONTHLY_PRICE)
        AS DECIMAL(10,2)
    ) AS maximum_monthly_price,

    SUM(CASE
        WHEN IS_ACTIVE_SUBSCRIPTION = 1 THEN 1
        ELSE 0
    END) AS active_subscriptions

FROM dbo.fct_subscriptions

GROUP BY
    PLAN_NAME

ORDER BY
    total_subscriptions DESC;
