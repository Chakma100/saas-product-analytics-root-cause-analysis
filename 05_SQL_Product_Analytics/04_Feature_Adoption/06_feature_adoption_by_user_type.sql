

--  Feature Adoption by User Type

WITH UserTypeTotals AS (
    SELECT
        USER_TYPE,
        COUNT(DISTINCT USER_ID) AS total_users
    FROM dbo.dim_users
    GROUP BY USER_TYPE
),

FeatureAdoption AS (
    SELECT
        u.USER_TYPE,
        f.FEATURE_NAME,
        COUNT(DISTINCT f.USER_ID) AS adopted_users
    FROM dbo.dim_users AS u
    INNER JOIN dbo.fct_feature_usage AS f
        ON u.USER_ID = f.USER_ID
    GROUP BY
        u.USER_TYPE,
        f.FEATURE_NAME
)

SELECT
    fa.USER_TYPE,
    fa.FEATURE_NAME,
    fa.adopted_users,
    ut.total_users,

    CAST(
        fa.adopted_users * 100.0 /
        NULLIF(ut.total_users, 0)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM FeatureAdoption AS fa

INNER JOIN UserTypeTotals AS ut
    ON fa.USER_TYPE = ut.USER_TYPE

ORDER BY
    fa.USER_TYPE,
    adoption_rate_percentage DESC;
