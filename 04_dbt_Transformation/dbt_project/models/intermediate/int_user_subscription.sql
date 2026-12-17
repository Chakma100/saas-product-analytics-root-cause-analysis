WITH users AS (

    SELECT
        user_id
    FROM {{ ref('stg_users') }}

),

subscription_metrics AS (

    SELECT
        user_id,

        COUNT(DISTINCT subscription_id) AS total_subscriptions,

        COUNT_IF(subscription_status = 'active') AS active_subscriptions,

        COUNT_IF(subscription_status = 'canceled') AS canceled_subscriptions,

        COUNT_IF(subscription_status = 'past due') AS past_due_subscriptions,

        SUM(
            CASE
                WHEN subscription_status = 'active'
                THEN monthly_price
                ELSE 0
            END
        ) AS active_monthly_revenue,

        MIN(start_date) AS first_subscription_date,

        MAX(start_date) AS latest_subscription_date

    FROM {{ ref('stg_subscriptions') }}

    GROUP BY user_id

)

SELECT
    u.user_id,

    COALESCE(s.total_subscriptions, 0) AS total_subscriptions,

    COALESCE(s.active_subscriptions, 0) AS active_subscriptions,

    COALESCE(s.canceled_subscriptions, 0) AS canceled_subscriptions,

    COALESCE(s.past_due_subscriptions, 0) AS past_due_subscriptions,

    COALESCE(s.active_monthly_revenue, 0) AS active_monthly_revenue,

    s.first_subscription_date,

    s.latest_subscription_date

FROM users u

LEFT JOIN subscription_metrics s
    ON u.user_id = s.user_id