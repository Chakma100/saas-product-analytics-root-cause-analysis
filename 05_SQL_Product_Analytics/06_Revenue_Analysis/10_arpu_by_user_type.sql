

-- ARPU by User Type

WITH UserRevenue AS (
    SELECT
        u.USER_TYPE,
        COUNT(DISTINCT u.USER_ID) AS total_users,
        SUM(
            CASE
                WHEN p.IS_SUCCESSFUL_PAYMENT = 1
                THEN p.AMOUNT
                ELSE 0
            END
        ) AS total_revenue
    FROM dbo.dim_users u
    LEFT JOIN dbo.fct_payments p
        ON u.USER_ID = p.USER_ID
    GROUP BY
        u.USER_TYPE
)
SELECT
    USER_TYPE,
    total_users,
    CAST(total_revenue AS DECIMAL(18,2))
        AS total_successful_revenue,
    CAST(
        total_revenue * 1.0 /
        NULLIF(total_users, 0)
        AS DECIMAL(10,2)
    ) AS arpu
FROM UserRevenue
ORDER BY arpu DESC;
