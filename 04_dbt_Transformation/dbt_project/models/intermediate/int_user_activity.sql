
WITH users AS (

    SELECT *
    FROM {{ ref('stg_users') }}

),

session_metrics AS (

    SELECT
        user_id,
        COUNT(DISTINCT session_id) AS total_sessions,
        ROUND(AVG(duration_minutes), 2) AS avg_session_duration,
        SUM(duration_minutes) AS total_session_duration,
        SUM(events_count) AS total_session_events

    FROM {{ ref('stg_sessions') }}
    GROUP BY user_id

),

event_metrics AS (

    SELECT
        user_id,
        COUNT(DISTINCT event_id) AS total_product_events,
        COUNT(DISTINCT TO_DATE(event_timestamp)) AS active_days,
        MIN(event_timestamp) AS first_event_timestamp,
        MAX(event_timestamp) AS last_event_timestamp

    FROM {{ ref('stg_product_events') }}
    GROUP BY user_id

),

feature_metrics AS (

    SELECT
        user_id,
        COUNT(DISTINCT feature_name) AS unique_features_used,
        SUM(usage_count) AS total_feature_usage

    FROM {{ ref('stg_feature_usage') }}
    GROUP BY user_id

)

SELECT
    u.user_id,
    u.signup_date,
    u.country,
    u.acquisition_source,
    u.user_type,
    u.company_size,

    COALESCE(s.total_sessions, 0) AS total_sessions,
    COALESCE(s.avg_session_duration, 0) AS avg_session_duration,
    COALESCE(s.total_session_duration, 0) AS total_session_duration,
    COALESCE(s.total_session_events, 0) AS total_session_events,

    COALESCE(e.total_product_events, 0) AS total_product_events,
    COALESCE(e.active_days, 0) AS active_days,
    e.first_event_timestamp,
    e.last_event_timestamp,

    COALESCE(f.unique_features_used, 0) AS unique_features_used,
    COALESCE(f.total_feature_usage, 0) AS total_feature_usage

FROM users u

LEFT JOIN session_metrics s
    ON u.user_id = s.user_id

LEFT JOIN event_metrics e
    ON u.user_id = e.user_id

LEFT JOIN feature_metrics f
    ON u.user_id = f.user_id
