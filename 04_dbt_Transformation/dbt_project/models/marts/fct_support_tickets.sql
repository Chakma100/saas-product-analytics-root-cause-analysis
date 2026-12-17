WITH support_tickets AS (

    SELECT *
    FROM {{ ref('stg_support_tickets') }}

),

final AS (

    SELECT
        ticket_id,
        user_id,
        category,
        priority,
        ticket_status,
        resolution_hours,
        ticket_date,

        YEAR(ticket_date) AS ticket_year,

        MONTH(ticket_date) AS ticket_month,

        DAY(ticket_date) AS ticket_day,

        DAYOFWEEK(ticket_date) AS ticket_day_of_week,

        CASE
            WHEN ticket_status IN ('resolved', 'closed') THEN TRUE
            ELSE FALSE
        END AS is_resolved

    FROM support_tickets

)

SELECT *
FROM final