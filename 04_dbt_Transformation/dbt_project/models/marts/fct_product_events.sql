
WITH product_events AS (

    SELECT *
    FROM {{ ref('stg_product_events') }}

),

final AS (

    SELECT
        event_id,
        user_id,
        event_name,
        feature_name,
        event_timestamp,

        TO_DATE(event_timestamp) AS event_date,

        YEAR(event_timestamp) AS event_year,

        MONTH(event_timestamp) AS event_month,

        DAY(event_timestamp) AS event_day,

        DAYOFWEEK(event_timestamp) AS event_day_of_week,

        device_type

    FROM product_events

)

SELECT *
FROM final
