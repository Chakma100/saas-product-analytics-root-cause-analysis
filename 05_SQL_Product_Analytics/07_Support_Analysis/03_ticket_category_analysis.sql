

-- Ticket Category Analysis

SELECT
    CATEGORY,
    COUNT(*) AS total_tickets,
    COUNT(DISTINCT USER_ID) AS unique_users,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS ticket_percentage
FROM dbo.fct_support_tickets
GROUP BY CATEGORY
ORDER BY total_tickets DESC;
