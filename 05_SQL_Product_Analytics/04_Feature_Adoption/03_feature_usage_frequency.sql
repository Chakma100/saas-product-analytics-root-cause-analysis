

-- Feature Usage Frequency Analysis

SELECT
    FEATURE_NAME,

    COUNT(*) AS total_usage_records,

    COUNT(DISTINCT USER_ID) AS unique_users,

    SUM(USAGE_COUNT) AS total_usage_count,

    CAST(
        AVG(CAST(USAGE_COUNT AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS avg_usage_per_record,

    CAST(
        SUM(USAGE_COUNT) * 1.0 /
        NULLIF(COUNT(DISTINCT USER_ID), 0)
        AS DECIMAL(10,2)
    ) AS avg_usage_per_user

FROM dbo.fct_feature_usage

GROUP BY
    FEATURE_NAME

ORDER BY
    total_usage_count DESC;
