

-- Unresolved Tickets by Ticket Status

SELECT
    TICKET_STATUS,
    COUNT(*) AS total_tickets,
    COUNT(DISTINCT USER_ID) AS affected_users,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS ticket_percentage

FROM dbo.fct_support_tickets
WHERE IS_RESOLVED = 0
GROUP BY TICKET_STATUS
ORDER BY total_tickets DESC;
