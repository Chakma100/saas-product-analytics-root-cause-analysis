

-- Unresolved Tickets by Category

SELECT
    CATEGORY,
    COUNT(*) AS unresolved_tickets,

    COUNT(DISTINCT USER_ID) AS affected_users,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS unresolved_ticket_percentage

FROM dbo.fct_support_tickets
WHERE IS_RESOLVED = 0
GROUP BY CATEGORY
ORDER BY unresolved_tickets DESC;
