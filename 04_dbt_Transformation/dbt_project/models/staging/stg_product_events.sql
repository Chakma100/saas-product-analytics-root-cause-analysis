
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'product_events_raw') }}

),

renamed AS (

    SELECT
        event_id,
        user_id,
        TRIM(LOWER(event_name)) AS event_name,
        TRIM(LOWER(feature_name)) AS feature_name,
        CAST(event_timestamp AS TIMESTAMP_NTZ) AS event_timestamp,
        TRIM(LOWER(device_type)) AS device_type

    FROM source

)

SELECT *
FROM renamed
