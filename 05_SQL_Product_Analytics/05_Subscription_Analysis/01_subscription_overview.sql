

-- Subscription Overview

SELECT
    COUNT(*) AS total_subscriptions,

    COUNT(DISTINCT USER_ID) AS unique_subscribed_users,

    COUNT(DISTINCT PLAN_NAME) AS total_subscription_plans,

    COUNT(DISTINCT SUBSCRIPTION_STATUS) AS total_subscription_statuses,

    SUM(CASE
        WHEN IS_ACTIVE_SUBSCRIPTION = 1 THEN 1
        ELSE 0
    END) AS active_subscriptions,

    SUM(CASE
        WHEN IS_ACTIVE_SUBSCRIPTION = 0 THEN 1
        ELSE 0
    END) AS inactive_subscriptions,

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

    MIN(START_DATE) AS first_subscription_date,

    MAX(START_DATE) AS latest_subscription_date,

    CAST(
        AVG(CAST(SUBSCRIPTION_DURATION_DAYS AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_subscription_duration_days

FROM dbo.fct_subscriptions;
