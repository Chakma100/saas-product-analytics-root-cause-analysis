

-- D7 and D30 Retention Analysis

WITH user_activity AS (
    SELECT DISTINCT
        user_id,
        CAST(event_timestamp AS DATE) AS activity_date
    FROM dbo.fct_product_events
),
user_retention AS (
    SELECT
        u.user_id,
        CAST(u.signup_date AS DATE) AS signup_date,

        MAX(CASE
            WHEN a.activity_date > CAST(u.signup_date AS DATE)
             AND a.activity_date <= DATEADD(DAY, 7, CAST(u.signup_date AS DATE))
            THEN 1 ELSE 0
        END) AS retained_d7,

        MAX(CASE
            WHEN a.activity_date > CAST(u.signup_date AS DATE)
             AND a.activity_date <= DATEADD(DAY, 30, CAST(u.signup_date AS DATE))
            THEN 1 ELSE 0
        END) AS retained_d30

    FROM dbo.dim_users u
    LEFT JOIN user_activity a
        ON u.user_id = a.user_id
    GROUP BY
        u.user_id,
        CAST(u.signup_date AS DATE)
)
SELECT
    COUNT(*) AS total_users,

    SUM(retained_d7) AS d7_retained_users,

    ROUND(
        SUM(retained_d7) * 100.0 / COUNT(*),
        2
    ) AS d7_retention_rate,

    SUM(retained_d30) AS d30_retained_users,

    ROUND(
        SUM(retained_d30) * 100.0 / COUNT(*),
        2
    ) AS d30_retention_rate

FROM user_retention
WHERE signup_date <= DATEADD(DAY, -30, CAST(GETDATE() AS DATE));
