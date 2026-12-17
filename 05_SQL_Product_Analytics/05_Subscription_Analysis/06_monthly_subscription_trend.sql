

-- Monthly Subscription Trend

WITH MonthlySubscriptions AS (
    SELECT
        SUBSCRIPTION_YEAR,
        SUBSCRIPTION_MONTH,

        COUNT(*) AS total_subscriptions,

        COUNT(DISTINCT USER_ID) AS unique_users,

        SUM(CASE
            WHEN IS_ACTIVE_SUBSCRIPTION = 1 THEN 1
            ELSE 0
        END) AS active_subscriptions,

        SUM(CASE
            WHEN SUBSCRIPTION_STATUS = 'canceled' THEN 1
            ELSE 0
        END) AS canceled_subscriptions

    FROM dbo.fct_subscriptions

    GROUP BY
        SUBSCRIPTION_YEAR,
        SUBSCRIPTION_MONTH
),

MonthlyGrowth AS (
    SELECT
        *,
        LAG(total_subscriptions) OVER (
            ORDER BY SUBSCRIPTION_YEAR, SUBSCRIPTION_MONTH
        ) AS previous_month_subscriptions

    FROM MonthlySubscriptions
)

SELECT
    SUBSCRIPTION_YEAR,
    SUBSCRIPTION_MONTH,
    total_subscriptions,
    unique_users,
    active_subscriptions,
    canceled_subscriptions,

    total_subscriptions - previous_month_subscriptions
        AS subscription_change,

    CAST(
        (total_subscriptions - previous_month_subscriptions) * 100.0 /
        NULLIF(previous_month_subscriptions, 0)
        AS DECIMAL(10,2)
    ) AS month_over_month_growth_percentage

FROM MonthlyGrowth

ORDER BY
    SUBSCRIPTION_YEAR,
    SUBSCRIPTION_MONTH;
