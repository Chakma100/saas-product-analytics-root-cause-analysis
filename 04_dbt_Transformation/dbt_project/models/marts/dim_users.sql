
WITH users AS (

    SELECT *
    FROM {{ ref('stg_users') }}

),

activity AS (

    SELECT *
    FROM {{ ref('int_user_activity') }}

),

subscriptions AS (

    SELECT *
    FROM {{ ref('int_user_subscription') }}

),

support AS (

    SELECT *
    FROM {{ ref('int_user_support') }}

)

SELECT

    -- User information
    u.user_id,
    u.signup_date,
    u.country,
    u.acquisition_source,
    u.user_type,
    u.company_size,

    -- User activity metrics
    a.total_sessions,
    a.avg_session_duration,
    a.total_session_duration,
    a.total_session_events,
    a.total_product_events,
    a.active_days,
    a.first_event_timestamp,
    a.last_event_timestamp,
    a.unique_features_used,
    a.total_feature_usage,

    -- Subscription metrics
    s.total_subscriptions,
    s.active_subscriptions,
    s.canceled_subscriptions,
    s.past_due_subscriptions,
    s.active_monthly_revenue,
    s.first_subscription_date,
    s.latest_subscription_date,

    -- Support metrics
    sp.total_support_tickets,
    sp.open_tickets,
    sp.resolved_tickets,
    sp.closed_tickets,
    sp.high_priority_tickets,
    sp.critical_priority_tickets,
    sp.avg_resolution_hours,
    sp.total_resolution_hours,
    sp.first_support_ticket_date,
    sp.latest_support_ticket_date

FROM users u

LEFT JOIN activity a
    ON u.user_id = a.user_id

LEFT JOIN subscriptions s
    ON u.user_id = s.user_id

LEFT JOIN support sp
    ON u.user_id = sp.user_id
