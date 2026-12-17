
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'users_raw') }}

),

renamed AS (

    SELECT
        user_id,
        CAST(signup_date AS DATE) AS signup_date,
        TRIM(LOWER(country)) AS country,
        TRIM(LOWER(acquisition_source)) AS acquisition_source,
        TRIM(LOWER(user_type)) AS user_type,
        TRIM(LOWER(company_size)) AS company_size

    FROM source

)

SELECT *
FROM renamed
