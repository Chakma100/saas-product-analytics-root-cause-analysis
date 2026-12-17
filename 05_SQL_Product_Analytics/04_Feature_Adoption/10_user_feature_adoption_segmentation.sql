

-- User Feature Adoption Segmentation

WITH UserFeatureCounts AS (
    SELECT
        u.USER_ID,
        COUNT(DISTINCT f.FEATURE_NAME) AS adopted_feature_count

    FROM dbo.dim_users AS u

    LEFT JOIN dbo.fct_feature_usage AS f
        ON u.USER_ID = f.USER_ID

    GROUP BY
        u.USER_ID
),

UserSegments AS (
    SELECT
        USER_ID,
        adopted_feature_count,

        CASE
            WHEN adopted_feature_count = 0
                THEN 'No Adoption'

            WHEN adopted_feature_count BETWEEN 1 AND 2
                THEN 'Low Adoption'

            WHEN adopted_feature_count BETWEEN 3 AND 4
                THEN 'Medium Adoption'

            WHEN adopted_feature_count = 5
                THEN 'High Adoption'
        END AS adoption_segment

    FROM UserFeatureCounts
)

SELECT
    adoption_segment,

    COUNT(*) AS total_users,

    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM dbo.dim_users)
        AS DECIMAL(10,2)
    ) AS user_percentage

FROM UserSegments

GROUP BY
    adoption_segment

ORDER BY
    CASE adoption_segment
        WHEN 'No Adoption' THEN 1
        WHEN 'Low Adoption' THEN 2
        WHEN 'Medium Adoption' THEN 3
        WHEN 'High Adoption' THEN 4
    END;
