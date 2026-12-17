

-- Month-over-Month Revenue Growth

WITH MonthlyRevenue AS (
    SELECT
        PAYMENT_YEAR,
        PAYMENT_MONTH,

        SUM(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT ELSE 0
        END) AS monthly_revenue

    FROM dbo.fct_payments

    GROUP BY
        PAYMENT_YEAR,
        PAYMENT_MONTH
),

RevenueGrowth AS (
    SELECT
        PAYMENT_YEAR,
        PAYMENT_MONTH,
        monthly_revenue,

        LAG(monthly_revenue) OVER (
            ORDER BY PAYMENT_YEAR, PAYMENT_MONTH
        ) AS previous_month_revenue

    FROM MonthlyRevenue
)

SELECT
    PAYMENT_YEAR,
    PAYMENT_MONTH,

    CAST(
        monthly_revenue AS DECIMAL(18,2)
    ) AS monthly_revenue,

    CAST(
        previous_month_revenue AS DECIMAL(18,2)
    ) AS previous_month_revenue,

    CAST(
        monthly_revenue - previous_month_revenue
        AS DECIMAL(18,2)
    ) AS revenue_change,

    CAST(
        (monthly_revenue - previous_month_revenue)
        * 100.0 /
        NULLIF(previous_month_revenue, 0)
        AS DECIMAL(10,2)
    ) AS revenue_growth_percentage

FROM RevenueGrowth

ORDER BY
    PAYMENT_YEAR,
    PAYMENT_MONTH;
