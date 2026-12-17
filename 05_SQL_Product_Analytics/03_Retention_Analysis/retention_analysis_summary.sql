

-- Overall Retention Analysis Summary

WITH user_retention AS (
    SELECT
        u.user_id,
        u.user_type,
        u.country,
        u.company_size,
        u.acquisition_source,

        COUNT(DISTINCT CAST(e.event_timestamp AS DATE))
            AS active_days,

        MAX(CASE
            WHEN CAST(e.event_timestamp AS DATE) >
                 CAST(u.signup_date AS DATE)
             AND CAST(e.event_timestamp AS DATE) <=
                 DATEADD(DAY, 7, CAST(u.signup_date AS DATE))
            THEN 1 ELSE 0
        END) AS retained_d7,

        MAX(CASE
            WHEN CAST(e.event_timestamp AS DATE) >
                 CAST(u.signup_date AS DATE)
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
        u.user_type,
        u.country,
        u.company_size,
        u.acquisition_source
),

segment_summary AS (

    -- Overall retention
    SELECT
        'Overall' AS analysis_group,
        'All Users' AS segment,
        COUNT(*) AS total_users,
        SUM(CASE WHEN active_days > 1 THEN 1 ELSE 0 END)
            AS returned_users,
        SUM(retained_d7) AS d7_retained_users,
        SUM(retained_d30) AS d30_retained_users
    FROM user_retention

    UNION ALL

    -- Retention by user type
    SELECT
        'User Type',
        user_type,
        COUNT(*),
        SUM(CASE WHEN active_days > 1 THEN 1 ELSE 0 END),
        SUM(retained_d7),
        SUM(retained_d30)
    FROM user_retention
    GROUP BY user_type

    UNION ALL

    -- Retention by country
    SELECT
        'Country',
        country,
        COUNT(*),
        SUM(CASE WHEN active_days > 1 THEN 1 ELSE 0 END),
        SUM(retained_d7),
        SUM(retained_d30)
    FROM user_retention
    GROUP BY country

    UNION ALL

    -- Retention by company size
    SELECT
        'Company Size',
        company_size,
        COUNT(*),
        SUM(CASE WHEN active_days > 1 THEN 1 ELSE 0 END),
        SUM(retained_d7),
        SUM(retained_d30)
    FROM user_retention
    GROUP BY company_size

    UNION ALL

    -- Retention by acquisition source
    SELECT
        'Acquisition Source',
        acquisition_source,
        COUNT(*),
        SUM(CASE WHEN active_days > 1 THEN 1 ELSE 0 END),
        SUM(retained_d7),
        SUM(retained_d30)
    FROM user_retention
    GROUP BY acquisition_source
)

SELECT
    analysis_group,
    segment,
    total_users,
    returned_users,

    CAST(
        returned_users * 100.0 / NULLIF(total_users, 0)
        AS DECIMAL(5,2)
    ) AS overall_return_rate,

    d7_retained_users,

    CAST(
        d7_retained_users * 100.0 / NULLIF(total_users, 0)
        AS DECIMAL(5,2)
    ) AS d7_retention_rate,

    d30_retained_users,

    CAST(
        d30_retained_users * 100.0 / NULLIF(total_users, 0)
        AS DECIMAL(5,2)
    ) AS d30_retention_rate

FROM segment_summary

ORDER BY
    CASE analysis_group
        WHEN 'Overall' THEN 1
        WHEN 'User Type' THEN 2
        WHEN 'Country' THEN 3
        WHEN 'Company Size' THEN 4
        WHEN 'Acquisition Source' THEN 5
    END,
    segment;
