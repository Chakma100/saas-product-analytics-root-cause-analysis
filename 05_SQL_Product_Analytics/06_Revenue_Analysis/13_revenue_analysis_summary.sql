

-- Revenue Analysis Summary

-- 1. Overall Revenue Summary

SELECT
    'Overall' AS analysis_type,
    'All Users' AS segment,

    COUNT(*) AS successful_payment_count,

    COUNT(DISTINCT USER_ID) AS unique_paying_users,

    CAST(
        SUM(AMOUNT) AS DECIMAL(18,2)
    ) AS total_revenue,

    CAST(
        AVG(AMOUNT) AS DECIMAL(10,2)
    ) AS average_payment_amount

FROM dbo.fct_payments
WHERE IS_SUCCESSFUL_PAYMENT = 1

UNION ALL

-- 2. Revenue by User Type

SELECT
    'User Type',
    u.USER_TYPE,

    COUNT(*),

    COUNT(DISTINCT p.USER_ID),

    CAST(SUM(p.AMOUNT) AS DECIMAL(18,2)),

    CAST(AVG(p.AMOUNT) AS DECIMAL(10,2))

FROM dbo.fct_payments p
INNER JOIN dbo.dim_users u
    ON p.USER_ID = u.USER_ID

WHERE p.IS_SUCCESSFUL_PAYMENT = 1

GROUP BY u.USER_TYPE

UNION ALL

-- 3. Revenue by Country

SELECT
    'Country',
    u.COUNTRY,

    COUNT(*),

    COUNT(DISTINCT p.USER_ID),

    CAST(SUM(p.AMOUNT) AS DECIMAL(18,2)),

    CAST(AVG(p.AMOUNT) AS DECIMAL(10,2))

FROM dbo.fct_payments p
INNER JOIN dbo.dim_users u
    ON p.USER_ID = u.USER_ID

WHERE p.IS_SUCCESSFUL_PAYMENT = 1

GROUP BY u.COUNTRY

UNION ALL

-- 4. Revenue by Company Size

SELECT
    'Company Size',
    u.COMPANY_SIZE,

    COUNT(*),

    COUNT(DISTINCT p.USER_ID),

    CAST(SUM(p.AMOUNT) AS DECIMAL(18,2)),

    CAST(AVG(p.AMOUNT) AS DECIMAL(10,2))

FROM dbo.fct_payments p
INNER JOIN dbo.dim_users u
    ON p.USER_ID = u.USER_ID

WHERE p.IS_SUCCESSFUL_PAYMENT = 1

GROUP BY u.COMPANY_SIZE

ORDER BY
    analysis_type,
    total_revenue DESC;
