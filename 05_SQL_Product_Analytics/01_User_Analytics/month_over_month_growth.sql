

-- Month-over-Month User Growth Analysis

WITH monthly_users AS (

    SELECT
        DATEFROMPARTS(
            YEAR(signup_date),
            MONTH(signup_date),
            1
        ) AS signup_month,

        COUNT(*) AS new_users

    FROM dbo.dim_users

    GROUP BY
        YEAR(signup_date),
        MONTH(signup_date)

),

previous_month AS (

    SELECT
        signup_month,
        new_users,

        LAG(new_users) OVER (
            ORDER BY signup_month
        ) AS previous_month_users

    FROM monthly_users

)

SELECT
    signup_month,
    new_users,
    previous_month_users,

    ROUND(
        (new_users - previous_month_users) * 100.0
        / NULLIF(previous_month_users, 0),
        2
    ) AS mom_growth_percentage

FROM previous_month

ORDER BY signup_month;
