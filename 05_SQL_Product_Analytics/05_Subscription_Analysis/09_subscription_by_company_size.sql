

-- Subscription Analysis by Company Size

SELECT
    u.COMPANY_SIZE,

    COUNT(*) AS total_subscriptions,

    COUNT(DISTINCT s.USER_ID) AS unique_users,

    SUM(CASE
        WHEN s.SUBSCRIPTION_STATUS = 'active'
        THEN 1 ELSE 0
    END) AS active_subscriptions,

    SUM(CASE
        WHEN s.SUBSCRIPTION_STATUS = 'canceled'
        THEN 1 ELSE 0
    END) AS canceled_subscriptions,

    SUM(CASE
        WHEN s.SUBSCRIPTION_STATUS = 'past due'
        THEN 1 ELSE 0
    END) AS past_due_subscriptions,

    CAST(
        SUM(CASE
            WHEN s.IS_ACTIVE_SUBSCRIPTION = 1
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS active_subscription_rate,

    CAST(
        AVG(s.MONTHLY_PRICE)
        AS DECIMAL(10,2)
    ) AS average_monthly_price,

    CAST(
        AVG(CAST(s.SUBSCRIPTION_DURATION_DAYS AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_subscription_duration_days

FROM dbo.fct_subscriptions AS s

INNER JOIN dbo.dim_users AS u
    ON s.USER_ID = u.USER_ID

GROUP BY
    u.COMPANY_SIZE

ORDER BY
    total_subscriptions DESC;
