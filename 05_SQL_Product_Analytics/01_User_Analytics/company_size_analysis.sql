

-- Company Size Analysis

SELECT
    company_size,

    COUNT(*) AS total_users,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS user_percentage

FROM dbo.dim_users

GROUP BY company_size

ORDER BY total_users DESC;
