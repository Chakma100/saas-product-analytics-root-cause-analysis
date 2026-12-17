

-- Feature Adoption by Country

WITH CountryTotals AS (
    SELECT
        COUNTRY,
        COUNT(DISTINCT USER_ID) AS total_users
    FROM dbo.dim_users
    GROUP BY COUNTRY
),

FeatureAdoption AS (
    SELECT
        u.COUNTRY,
        f.FEATURE_NAME,
        COUNT(DISTINCT f.USER_ID) AS adopted_users
    FROM dbo.dim_users AS u
    INNER JOIN dbo.fct_feature_usage AS f
        ON u.USER_ID = f.USER_ID
    GROUP BY
        u.COUNTRY,
        f.FEATURE_NAME
)

SELECT
    fa.COUNTRY,
    fa.FEATURE_NAME,
    fa.adopted_users,
    ct.total_users,

    CAST(
        fa.adopted_users * 100.0 /
        NULLIF(ct.total_users, 0)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM FeatureAdoption AS fa

INNER JOIN CountryTotals AS ct
    ON fa.COUNTRY = ct.COUNTRY

ORDER BY
    fa.COUNTRY,
    adoption_rate_percentage DESC;
