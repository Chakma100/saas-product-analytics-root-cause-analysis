
-- Monthly Feature Adoption Trend

WITH MonthlyTotals AS (
    SELECT
        USAGE_YEAR,
        USAGE_MONTH,
        COUNT(DISTINCT USER_ID) AS total_active_users
    FROM dbo.fct_feature_usage
    GROUP BY
        USAGE_YEAR,
        USAGE_MONTH
),

MonthlyFeatureAdoption AS (
    SELECT
        USAGE_YEAR,
        USAGE_MONTH,
        FEATURE_NAME,
        COUNT(DISTINCT USER_ID) AS adopted_users
    FROM dbo.fct_feature_usage
    GROUP BY
        USAGE_YEAR,
        USAGE_MONTH,
        FEATURE_NAME
)

SELECT
    mfa.USAGE_YEAR,
    mfa.USAGE_MONTH,
    mfa.FEATURE_NAME,
    mfa.adopted_users,
    mt.total_active_users,

    CAST(
        mfa.adopted_users * 100.0 /
        NULLIF(mt.total_active_users, 0)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage

FROM MonthlyFeatureAdoption AS mfa

INNER JOIN MonthlyTotals AS mt
    ON mfa.USAGE_YEAR = mt.USAGE_YEAR
    AND mfa.USAGE_MONTH = mt.USAGE_MONTH

ORDER BY
    mfa.USAGE_YEAR,
    mfa.USAGE_MONTH,
    mfa.FEATURE_NAME;
