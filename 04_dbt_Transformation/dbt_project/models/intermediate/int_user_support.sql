WITH users AS (

    SELECT
        user_id
    FROM {{ ref('stg_users') }}

),

support_metrics AS (

    SELECT
        user_id,

        COUNT(DISTINCT ticket_id) AS total_support_tickets,

        COUNT_IF(ticket_status = 'open') AS open_tickets,

        COUNT_IF(ticket_status = 'resolved') AS resolved_tickets,

        COUNT_IF(ticket_status = 'closed') AS closed_tickets,

        COUNT_IF(priority = 'high') AS high_priority_tickets,

        COUNT_IF(priority = 'critical') AS critical_priority_tickets,

        ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours,

        ROUND(SUM(resolution_hours), 2) AS total_resolution_hours,

        MIN(ticket_date) AS first_support_ticket_date,

        MAX(ticket_date) AS latest_support_ticket_date

    FROM {{ ref('stg_support_tickets') }}

    GROUP BY user_id

)

SELECT
    u.user_id,

    COALESCE(s.total_support_tickets, 0) AS total_support_tickets,

    COALESCE(s.open_tickets, 0) AS open_tickets,

    COALESCE(s.resolved_tickets, 0) AS resolved_tickets,

    COALESCE(s.closed_tickets, 0) AS closed_tickets,

    COALESCE(s.high_priority_tickets, 0) AS high_priority_tickets,

    COALESCE(s.critical_priority_tickets, 0) AS critical_priority_tickets,

    COALESCE(s.avg_resolution_hours, 0) AS avg_resolution_hours,

    COALESCE(s.total_resolution_hours, 0) AS total_resolution_hours,

    s.first_support_ticket_date,

    s.latest_support_ticket_date

FROM users u

LEFT JOIN support_metrics s
    ON u.user_id = s.user_id