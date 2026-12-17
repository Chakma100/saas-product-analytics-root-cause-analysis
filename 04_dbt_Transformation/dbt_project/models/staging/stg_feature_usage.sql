
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'feature_usage_raw') }}

),

renamed AS (

    SELECT
        usage_id,
        user_id,
        TRIM(LOWER(feature_name)) AS feature_name,
        usage_count,
        CAST(usage_date AS DATE) AS usage_date

    FROM source

)

SELECT *
FROM renamed
