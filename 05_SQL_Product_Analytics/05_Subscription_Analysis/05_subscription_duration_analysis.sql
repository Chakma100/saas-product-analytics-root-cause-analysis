

-- Subscription Duration Analysis

WITH DurationSegments AS (
    SELECT
        USER_ID,
        SUBSCRIPTION_ID,
        SUBSCRIPTION_DURATION_DAYS,

        CASE
            WHEN SUBSCRIPTION_DURATION_DAYS < 90
                THEN 'Short (<90 Days)'

            WHEN SUBSCRIPTION_DURATION_DAYS < 180
                THEN 'Medium (90-179 Days)'

            WHEN SUBSCRIPTION_DURATION_DAYS < 365
                THEN 'Long (180-364 Days)'

            ELSE 'Very Long (365+ Days)'
        END AS duration_category

    FROM dbo.fct_subscriptions
)

SELECT
    duration_category,

    COUNT(*) AS total_subscriptions,

    COUNT(DISTINCT USER_ID) AS unique_users,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS subscription_percentage,

    CAST(
        AVG(CAST(SUBSCRIPTION_DURATION_DAYS AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_duration_days,

    MIN(SUBSCRIPTION_DURATION_DAYS) AS minimum_duration_days,

    MAX(SUBSCRIPTION_DURATION_DAYS) AS maximum_duration_days

FROM DurationSegments

GROUP BY
    duration_category

ORDER BY
    CASE duration_category
        WHEN 'Short (<90 Days)' THEN 1
        WHEN 'Medium (90-179 Days)' THEN 2
        WHEN 'Long (180-364 Days)' THEN 3
        WHEN 'Very Long (365+ Days)' THEN 4
    END;
