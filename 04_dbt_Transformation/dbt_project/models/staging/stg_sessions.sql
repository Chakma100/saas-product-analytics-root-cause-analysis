
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'sessions_raw') }}

),

renamed AS (

    SELECT
        session_id,
        user_id,
        CAST(session_start AS TIMESTAMP_NTZ) AS session_start,
        CAST(session_end AS TIMESTAMP_NTZ) AS session_end,
        duration_minutes,
        events_count

    FROM source

)

SELECT *
FROM renamed
