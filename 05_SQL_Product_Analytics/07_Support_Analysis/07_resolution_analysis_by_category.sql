

-- Ticket Resolution Analysis by Category

SELECT
    CATEGORY,
    COUNT(*) AS total_tickets,

    SUM(
        CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END
    ) AS resolved_tickets,

    CAST(
        SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS resolution_rate,

    AVG(
        CASE
            WHEN IS_RESOLVED = 1
            THEN RESOLUTION_HOURS
        END
    ) AS average_resolution_hours

FROM dbo.fct_support_tickets
GROUP BY CATEGORY
ORDER BY resolution_rate ASC;
