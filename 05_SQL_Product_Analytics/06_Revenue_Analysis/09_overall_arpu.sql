

-- Overall Average Revenue Per User (ARPU)

WITH Revenue AS (
    SELECT
        SUM(
            CASE
                WHEN IS_SUCCESSFUL_PAYMENT = 1
                THEN AMOUNT
                ELSE 0
            END
        ) AS total_revenue
    FROM dbo.fct_payments
),
UserCount AS (
    SELECT
        COUNT(DISTINCT USER_ID) AS total_users
    FROM dbo.dim_users
)
SELECT
    CAST(r.total_revenue AS DECIMAL(18,2))
        AS total_successful_revenue,

    u.total_users,

    CAST(
        r.total_revenue * 1.0 /
        NULLIF(u.total_users, 0)
        AS DECIMAL(10,2)
    ) AS overall_arpu

FROM Revenue r
CROSS JOIN UserCount u;
