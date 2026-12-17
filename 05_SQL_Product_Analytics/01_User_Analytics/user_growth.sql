

-- Monthly User Growth Analysis

SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,

    COUNT(*) AS new_users

FROM dbo.dim_users

GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)

ORDER BY
    signup_year,
    signup_month;
