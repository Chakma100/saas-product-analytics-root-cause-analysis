
-- First Activity Month vs Signup Month

WITH first_activity AS (
    SELECT
        user_id,
        MIN(CAST(event_timestamp AS DATE)) AS first_activity_date
    FROM dbo.fct_product_events
    GROUP BY user_id
)

SELECT
    DATEDIFF(
        MONTH,
        DATEFROMPARTS(
            YEAR(u.signup_date),
            MONTH(u.signup_date),
            1
        ),
        DATEFROMPARTS(
            YEAR(f.first_activity_date),
            MONTH(f.first_activity_date),
            1
        )
    ) AS months_to_first_activity,

    COUNT(*) AS total_users

FROM dbo.dim_users u
INNER JOIN first_activity f
    ON u.user_id = f.user_id

GROUP BY
    DATEDIFF(
        MONTH,
        DATEFROMPARTS(
            YEAR(u.signup_date),
            MONTH(u.signup_date),
            1
        ),
        DATEFROMPARTS(
            YEAR(f.first_activity_date),
            MONTH(f.first_activity_date),
            1
        )
    )

ORDER BY months_to_first_activity;