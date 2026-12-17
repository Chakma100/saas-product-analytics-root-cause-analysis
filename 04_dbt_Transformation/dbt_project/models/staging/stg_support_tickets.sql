
WITH source AS (

    SELECT *
    FROM {{ source('raw', 'support_tickets_raw') }}

),

renamed AS (

    SELECT
        ticket_id,
        user_id,
        TRIM(LOWER(category)) AS category,
        TRIM(LOWER(priority)) AS priority,
        TRIM(LOWER(ticket_status)) AS ticket_status,
        CAST(resolution_hours AS NUMBER(10, 2)) AS resolution_hours,
        CAST(ticket_date AS DATE) AS ticket_date

    FROM source

)

SELECT *
FROM renamed
