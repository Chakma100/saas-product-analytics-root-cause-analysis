

-- Feature Adoption by Company Size

WITH CompanySizeTotals AS (
    SELECT
        COMPANY_SIZE,
        COUNT(DISTINCT USER_ID) AS total_users
    FROM dbo.dim_users
    GROUP BY COMPANY_SIZE
),

FeatureAdoption AS (
    SELECT
        u.COMPANY_SIZE,
        f.FEATURE_NAME,
        COUNT(DISTINCT f.USER_ID) AS adopted_users
    FROM dbo.dim_users AS u
    INNER JOIN dbo.fct_feature_usage AS f
        ON u.USER_ID = f.USER_ID
    GROUP BY
        u.COMPANY_SIZE,
        f.FEATURE_NAME
)

SELECT
    fa.COMPANY_SIZE,
    fa.FEATURE_NAME,
    fa.adopted_users,
    ct.total_users,

    CAST(
        fa.adopted_users * 100.0 /
        NULLIF(ct.total_users, 0)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM FeatureAdoption AS fa

INNER JOIN CompanySizeTotals AS ct
    ON fa.COMPANY_SIZE = ct.COMPANY_SIZE

ORDER BY
    fa.COMPANY_SIZE,
    adoption_rate_percentage DESC;
