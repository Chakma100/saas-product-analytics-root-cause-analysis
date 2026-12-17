

-- D7 and D30 Retention by Acquisition Source

WITH user_retention AS (
    SELECT
        u.user_id,
        u.acquisition_source,
        CAST(u.signup_date AS DATE) AS signup_date,

        MAX(CASE
            WHEN CAST(e.event_timestamp AS DATE) > CAST(u.signup_date AS DATE)
             AND CAST(e.event_timestamp AS DATE) <=
                 DATEADD(DAY, 7, CAST(u.signup_date AS DATE))
            THEN 1 ELSE 0
        END) AS retained_d7,

        MAX(CASE
            WHEN CAST(e.event_timestamp AS DATE) > CAST(u.signup_date AS DATE)
             AND CAST(e.event_timestamp AS DATE) <=
                 DATEADD(DAY, 30, CAST(u.signup_date AS DATE))
            THEN 1 ELSE 0
        END) AS retained_d30

    FROM dbo.dim_users u
    LEFT JOIN dbo.fct_product_events e
        ON u.user_id = e.user_id

    WHERE CAST(u.signup_date AS DATE) <=
          DATEADD(DAY, -30, CAST(GETDATE() AS DATE))

    GROUP BY
        u.user_id,
        u.acquisition_source,
        CAST(u.signup_date AS DATE)
)

SELECT
    acquisition_source,
    COUNT(*) AS total_users,

    SUM(retained_d7) AS d7_retained_users,

    CAST(
        SUM(retained_d7) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS d7_retention_rate,

    SUM(retained_d30) AS d30_retained_users,

    CAST(
        SUM(retained_d30) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS d30_retention_rate

FROM user_retention

GROUP BY acquisition_source
ORDER BY d30_retention_rate DESC;
