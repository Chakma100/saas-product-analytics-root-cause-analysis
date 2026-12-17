

-- Feature Adoption by Acquisition Source

WITH AcquisitionTotals AS (
    SELECT
        ACQUISITION_SOURCE,
        COUNT(DISTINCT USER_ID) AS total_users
    FROM dbo.dim_users
    GROUP BY ACQUISITION_SOURCE
),

FeatureAdoption AS (
    SELECT
        u.ACQUISITION_SOURCE,
        f.FEATURE_NAME,
        COUNT(DISTINCT f.USER_ID) AS adopted_users
    FROM dbo.dim_users AS u
    INNER JOIN dbo.fct_feature_usage AS f
        ON u.USER_ID = f.USER_ID
    GROUP BY
        u.ACQUISITION_SOURCE,
        f.FEATURE_NAME
)

SELECT
    fa.ACQUISITION_SOURCE,
    fa.FEATURE_NAME,
    fa.adopted_users,
    at.total_users,

    CAST(
        fa.adopted_users * 100.0 /
        NULLIF(at.total_users, 0)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM FeatureAdoption AS fa

INNER JOIN AcquisitionTotals AS at
    ON fa.ACQUISITION_SOURCE = at.ACQUISITION_SOURCE

ORDER BY
    fa.ACQUISITION_SOURCE,
    adoption_rate_percentage DESC;
