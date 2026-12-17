

-- Monthly Support Ticket Trend

SELECT
    TICKET_YEAR,
    TICKET_MONTH,
    COUNT(*) AS total_tickets,

    COUNT(DISTINCT USER_ID) AS unique_users,

    SUM(
        CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END
    ) AS resolved_tickets,

    CAST(
        SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS resolution_rate

FROM dbo.fct_support_tickets
GROUP BY
    TICKET_YEAR,
    TICKET_MONTH
ORDER BY
    TICKET_YEAR,
    TICKET_MONTH;
