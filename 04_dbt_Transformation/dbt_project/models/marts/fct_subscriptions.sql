WITH subscriptions AS (

    SELECT *
    FROM {{ ref('stg_subscriptions') }}

),

final AS (

    SELECT
        subscription_id,
        user_id,
        plan_name,
        subscription_status,
        start_date,
        monthly_price,
        end_date,

        YEAR(start_date) AS subscription_year,

        MONTH(start_date) AS subscription_month,

        DAY(start_date) AS subscription_day,

        DATEDIFF(
            DAY,
            start_date,
            COALESCE(end_date, CURRENT_DATE())
        ) AS subscription_duration_days,

        CASE
            WHEN subscription_status = 'active' THEN TRUE
            ELSE FALSE
        END AS is_active_subscription

    FROM subscriptions

)

SELECT *
FROM final