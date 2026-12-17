
-- User Overview Analysis

SELECT
    COUNT(*) AS total_users,

    COUNT(DISTINCT user_id) AS unique_users,

    COUNT(DISTINCT country) AS total_countries,

    COUNT(DISTINCT acquisition_source) AS acquisition_sources,

    COUNT(DISTINCT user_type) AS user_types,

    COUNT(DISTINCT company_size) AS company_size_categories,

    MIN(signup_date) AS first_signup_date,

    MAX(signup_date) AS latest_signup_date

FROM dbo.dim_users;
