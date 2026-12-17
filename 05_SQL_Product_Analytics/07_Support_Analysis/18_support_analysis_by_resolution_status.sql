

-- Support Ticket Analysis by Resolution Status

SELECT
    CASE
        WHEN IS_RESOLVED = 1 THEN 'Resolved'
        ELSE 'Unresolved'
    END AS resolution_status,

    COUNT(*) AS total_tickets,

    COUNT(DISTINCT USER_ID) AS affected_users,

    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS ticket_percentage,

    CAST(
        AVG(RESOLUTION_HOURS)
        AS DECIMAL(10,2)
    ) AS average_recorded_resolution_hours

FROM dbo.fct_support_tickets
GROUP BY IS_RESOLVED
ORDER BY total_tickets DESC;
