

-- Repeat Support Tickets by User

SELECT
    USER_ID,
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        AS resolved_tickets,
    SUM(CASE WHEN IS_RESOLVED = 0 THEN 1 ELSE 0 END)
        AS unresolved_tickets,
    COUNT(DISTINCT CATEGORY) AS distinct_ticket_categories
FROM dbo.fct_support_tickets
GROUP BY USER_ID
HAVING COUNT(*) > 1
ORDER BY total_tickets DESC;
