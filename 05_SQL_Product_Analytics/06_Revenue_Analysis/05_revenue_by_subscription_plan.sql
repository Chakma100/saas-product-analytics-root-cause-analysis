

-- Revenue by Subscription Plan

SELECT
    s.PLAN_NAME,

    COUNT(*) AS successful_payment_count,

    COUNT(DISTINCT p.USER_ID) AS unique_paying_users,

    CAST(
        SUM(p.AMOUNT) AS DECIMAL(18,2)
    ) AS total_revenue,

    CAST(
        AVG(p.AMOUNT) AS DECIMAL(10,2)
    ) AS average_payment_amount,

    CAST(
        SUM(p.AMOUNT) * 100.0 /
        SUM(SUM(p.AMOUNT)) OVER ()
        AS DECIMAL(10,2)
    ) AS revenue_contribution_percentage

FROM dbo.fct_payments p

INNER JOIN dbo.fct_subscriptions s
    ON p.USER_ID = s.USER_ID

WHERE p.IS_SUCCESSFUL_PAYMENT = 1

GROUP BY
    s.PLAN_NAME

ORDER BY
    total_revenue DESC;
