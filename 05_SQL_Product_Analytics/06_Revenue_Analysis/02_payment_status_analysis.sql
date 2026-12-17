

-- Payment Status Analysis

SELECT
    PAYMENT_STATUS,

    COUNT(*) AS total_payments,

    SUM(CASE
        WHEN IS_SUCCESSFUL_PAYMENT = 1
        THEN 1 ELSE 0
    END) AS successful_payments,

    SUM(CASE
        WHEN IS_SUCCESSFUL_PAYMENT = 0
        THEN 1 ELSE 0
    END) AS unsuccessful_payments,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS payment_status_percentage,

    CAST(
        SUM(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT ELSE 0
        END) AS DECIMAL(18,2)
    ) AS successful_revenue,

    CAST(
        AVG(AMOUNT) AS DECIMAL(10,2)
    ) AS average_payment_amount

FROM dbo.fct_payments

GROUP BY
    PAYMENT_STATUS

ORDER BY
    total_payments DESC;


-- Zero-Value Successful Payments

SELECT
    COUNT(*) AS zero_value_successful_payments,

    SUM(AMOUNT) AS total_zero_value_amount

FROM dbo.fct_payments

WHERE IS_SUCCESSFUL_PAYMENT = 1
  AND AMOUNT = 0;
