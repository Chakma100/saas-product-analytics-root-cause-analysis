
-- Revenue Overview

SELECT
    COUNT(*) AS total_payment_records,

    COUNT(DISTINCT USER_ID) AS unique_users,

    COUNT(DISTINCT PAYMENT_METHOD) AS payment_methods,

    COUNT(DISTINCT PAYMENT_STATUS) AS payment_statuses,

    SUM(CASE
        WHEN IS_SUCCESSFUL_PAYMENT = 1
        THEN 1 ELSE 0
    END) AS successful_payments,

    SUM(CASE
        WHEN IS_SUCCESSFUL_PAYMENT = 0
        THEN 1 ELSE 0
    END) AS unsuccessful_payments,

    CAST(
        SUM(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT ELSE 0
        END) AS DECIMAL(18,2)
    ) AS total_successful_revenue,

    CAST(
        AVG(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT
        END) AS DECIMAL(10,2)
    ) AS average_successful_payment,

    CAST(
        MIN(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT
        END) AS DECIMAL(10,2)
    ) AS minimum_successful_payment,

    CAST(
        MAX(CASE
            WHEN IS_SUCCESSFUL_PAYMENT = 1
            THEN AMOUNT
        END) AS DECIMAL(10,2)
    ) AS maximum_successful_payment,

    MIN(PAYMENT_DATE) AS first_payment_date,

    MAX(PAYMENT_DATE) AS last_payment_date

FROM dbo.fct_payments;
