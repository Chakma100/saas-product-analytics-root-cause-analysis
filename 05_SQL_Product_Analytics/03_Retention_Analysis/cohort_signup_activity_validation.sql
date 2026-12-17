

-- Validate Signup Date vs First Activity Date

WITH first_activity AS (
    SELECT
        user_id,
        MIN(CAST(event_timestamp AS DATE)) AS first_activity_date
    FROM dbo.fct_product_events
    GROUP BY user_id
)
SELECT
    COUNT(*) AS total_users,

    SUM(CASE
        WHEN CAST(u.signup_date AS DATE) =
             f.first_activity_date
        THEN 1 ELSE 0
    END) AS activity_on_signup_date,

    SUM(CASE
        WHEN f.first_activity_date >
             CAST(u.signup_date AS DATE)
        THEN 1 ELSE 0
    END) AS activity_after_signup_date,

    SUM(CASE
        WHEN f.first_activity_date <
             CAST(u.signup_date AS DATE)
        THEN 1 ELSE 0
    END) AS activity_before_signup_date,

    SUM(CASE
        WHEN f.first_activity_date IS NULL
        THEN 1 ELSE 0
    END) AS users_without_activity

FROM dbo.dim_users u
LEFT JOIN first_activity f
    ON u.user_id = f.user_id;
