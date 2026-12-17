

-- Overall Feature Adoption Rate

SELECT
    f.FEATURE_NAME,

    COUNT(DISTINCT f.USER_ID) AS adopted_users,

    (SELECT COUNT(*)
     FROM dbo.dim_users) AS total_users,

    CAST(
        COUNT(DISTINCT f.USER_ID) * 100.0 /
        (SELECT COUNT(*)
         FROM dbo.dim_users)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM dbo.fct_feature_usage AS f

GROUP BY
    f.FEATURE_NAME

ORDER BY
    adoption_rate_percentage DESC;
