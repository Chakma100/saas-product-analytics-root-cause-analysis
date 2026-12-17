
-- User Type Analysis

SELECT
    user_type,

    COUNT(*) AS total_users,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS user_percentage

FROM dbo.dim_users

GROUP BY user_type

ORDER BY total_users DESC;
