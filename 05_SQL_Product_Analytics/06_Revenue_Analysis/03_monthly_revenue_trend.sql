

-- Monthly Revenue Trend

SELECT
    PAYMENT_YEAR,
    PAYMENT_MONTH,

    COUNT(*) AS total_payment_records,

    SUM(CASE
        WHEN IS_SUCCESSFUL_PAYMENT = 1
        THEN 1 ELSE 0
    END) AS successful_payments,

    COUNT(DISTINCT CASE
        WHEN IS_SUCCESSFUL_PAYMENT = 1
        THEN USER_ID
    END) AS unique_paying_users,

    CAST(
        SUM(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT ELSE 0
        END) AS DECIMAL(18,2)
    ) AS monthly_revenue,

    CAST(
        AVG(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT
        END) AS DECIMAL(10,2)
    ) AS average_successful_payment

FROM dbo.fct_payments

GROUP BY
    PAYMENT_YEAR,
    PAYMENT_MONTH

ORDER BY
    PAYMENT_YEAR,
    PAYMENT_MONTH;
