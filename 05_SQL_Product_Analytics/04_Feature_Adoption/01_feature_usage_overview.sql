

-- Feature Usage Overview

SELECT
    COUNT(*) AS total_usage_records,

    COUNT(DISTINCT user_id) AS unique_users,

    COUNT(DISTINCT feature_name) AS total_features,

    CAST(
        COUNT(*) * 1.0 /
        NULLIF(COUNT(DISTINCT user_id), 0)
        AS DECIMAL(10,2)
    ) AS avg_feature_usage_per_user,

    MIN(CAST(usage_date AS DATE)) AS first_usage_date,

    MAX(CAST(usage_date AS DATE)) AS last_usage_date

FROM dbo.fct_feature_usage;
