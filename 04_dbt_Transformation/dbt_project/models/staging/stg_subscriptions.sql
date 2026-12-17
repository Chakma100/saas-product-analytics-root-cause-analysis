
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'subscriptions_raw') }}

),

renamed AS (

    SELECT
        subscription_id,
        user_id,
        TRIM(LOWER(plan_name)) AS plan_name,
        CAST(monthly_price AS NUMBER(10, 2)) AS monthly_price,
        TRIM(LOWER(subscription_status)) AS subscription_status,
        CAST(start_date AS DATE) AS start_date,
        CAST(end_date AS DATE) AS end_date

    FROM source

)

SELECT *
FROM renamed
