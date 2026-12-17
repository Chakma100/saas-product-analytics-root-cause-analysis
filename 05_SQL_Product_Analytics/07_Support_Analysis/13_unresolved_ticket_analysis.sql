

-- Unresolved Ticket Analysis

SELECT
    CATEGORY,
    PRIORITY,
    TICKET_STATUS,

    COUNT(*) AS unresolved_tickets,

    COUNT(DISTINCT USER_ID) AS affected_users,

    AVG(RESOLUTION_HOURS) AS average_recorded_resolution_hours

FROM dbo.fct_support_tickets
WHERE IS_RESOLVED = 0
GROUP BY
    CATEGORY,
    PRIORITY,
    TICKET_STATUS
ORDER BY
    unresolved_tickets DESC;
