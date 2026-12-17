

-- Resolution Time by Ticket Priority

SELECT
    PRIORITY,
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END) AS resolved_tickets,
    AVG(RESOLUTION_HOURS) AS average_resolution_hours,
    MIN(RESOLUTION_HOURS) AS minimum_resolution_hours,
    MAX(RESOLUTION_HOURS) AS maximum_resolution_hours
FROM dbo.fct_support_tickets
GROUP BY PRIORITY
ORDER BY average_resolution_hours DESC;
