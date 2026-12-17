


-- Support Ticket Analysis by Day of Week

SELECT
    DATENAME(WEEKDAY, TICKET_DATE) AS day_of_week,

    DATEPART(WEEKDAY, TICKET_DATE) AS day_number,

    COUNT(*) AS total_tickets,

    COUNT(DISTINCT USER_ID) AS affected_users,

    SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        AS resolved_tickets,

    CAST(
        SUM(CASE WHEN IS_RESOLVED = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS resolution_rate,

    CAST(
        AVG(
            CASE
                WHEN IS_RESOLVED = 1 THEN RESOLUTION_HOURS
            END
        )
        AS DECIMAL(10,2)
    ) AS average_resolution_hours

FROM dbo.fct_support_tickets
GROUP BY
    DATENAME(WEEKDAY, TICKET_DATE),
    DATEPART(WEEKDAY, TICKET_DATE)
ORDER BY day_number;
