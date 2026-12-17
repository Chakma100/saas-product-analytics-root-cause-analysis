

-- Least Popular Features

SELECT TOP 3
    FEATURE_NAME,

    COUNT(DISTINCT USER_ID) AS adopted_users,

    CAST(
        COUNT(DISTINCT USER_ID) * 100.0 /
        (SELECT COUNT(*)
         FROM dbo.dim_users)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM dbo.fct_feature_usage

GROUP BY
    FEATURE_NAME

ORDER BY
    adopted_users ASC;
