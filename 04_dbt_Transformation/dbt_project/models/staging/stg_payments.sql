
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'payments_raw') }}

),

renamed AS (

    SELECT
        payment_id,
        user_id,
        CAST(amount AS NUMBER(10, 2)) AS amount,
        TRIM(LOWER(payment_method)) AS payment_method,
        TRIM(LOWER(payment_status)) AS payment_status,
        CAST(payment_date AS DATE) AS payment_date

    FROM source

)

SELECT *
FROM renamed
