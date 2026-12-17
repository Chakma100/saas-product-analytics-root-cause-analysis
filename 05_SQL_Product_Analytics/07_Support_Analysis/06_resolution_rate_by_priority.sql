

-- Resolution Rate by Ticket Priority

SELECT
    PRIORITY,
    COUNT(*) AS total_tickets,

    SUM(
        CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END
    ) AS resolved_tickets,

    CAST(
        SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS resolution_rate,

    COUNT(*) -
    SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
    AS unresolved_tickets

FROM dbo.fct_support_tickets
GROUP BY PRIORITY
ORDER BY resolution_rate DESC;
