

-- Active vs Cancelled Subscriptions

SELECT
    SUBSCRIPTION_STATUS,

    COUNT(*) AS total_subscriptions,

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
        AVG(CAST(SUBSCRIPTION_DURATION_DAYS AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_subscription_duration_days,

    CAST(
        AVG(CAST(SUBSCRIPTION_DURATION_DAYS AS FLOAT)) / 30.0
        AS DECIMAL(10,2)
    ) AS average_duration_months

FROM dbo.fct_subscriptions

WHERE SUBSCRIPTION_STATUS IN ('active', 'canceled')

GROUP BY
    SUBSCRIPTION_STATUS

ORDER BY
    total_subscriptions DESC;
