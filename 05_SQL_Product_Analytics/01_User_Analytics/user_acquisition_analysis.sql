

-- User Acquisition Source Analysis

SELECT
    acquisition_source,

    COUNT(*) AS total_users,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS user_percentage

FROM dbo.dim_users

GROUP BY acquisition_source

ORDER BY total_users DESC;
