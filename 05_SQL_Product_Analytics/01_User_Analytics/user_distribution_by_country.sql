

-- User Distribution by Country

SELECT
    country,

    COUNT(*) AS total_users,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS user_percentage

FROM dbo.dim_users

GROUP BY country

ORDER BY total_users DESC;
