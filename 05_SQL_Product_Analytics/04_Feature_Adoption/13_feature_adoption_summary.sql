

-- Feature Adoption Summary

WITH UserTotals AS (
    SELECT
        COUNT(DISTINCT USER_ID) AS total_users
    FROM dbo.dim_users
),

FeatureMetrics AS (
    SELECT
        FEATURE_NAME,
        COUNT(DISTINCT USER_ID) AS adopted_users,
        COUNT(*) AS total_usage_records,
        SUM(USAGE_COUNT) AS total_usage_count
    FROM dbo.fct_feature_usage
    GROUP BY FEATURE_NAME
)

SELECT
    fm.FEATURE_NAME,
    ut.total_users,
    fm.adopted_users,

    CAST(
        fm.adopted_users * 100.0 /
        NULLIF(ut.total_users, 0)
        AS DECIMAL(10,2)
    ) AS adoption_rate_percentage,

    fm.total_usage_records,
    fm.total_usage_count,

    CAST(
        fm.total_usage_count * 1.0 /
        NULLIF(fm.adopted_users, 0)
        AS DECIMAL(10,2)
    ) AS avg_usage_per_user

FROM FeatureMetrics AS fm
CROSS JOIN UserTotals AS ut

ORDER BY
    adoption_rate_percentage DESC;
