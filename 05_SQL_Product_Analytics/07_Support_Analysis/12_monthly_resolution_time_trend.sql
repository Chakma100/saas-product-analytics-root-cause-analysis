

-- Monthly Resolution Time Trend

SELECT
    TICKET_YEAR,
    TICKET_MONTH,

    COUNT(*) AS total_tickets,

    SUM(
        CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END
    ) AS resolved_tickets,

    AVG(
        CASE
            WHEN IS_RESOLVED = 1
            THEN RESOLUTION_HOURS
        END
    ) AS average_resolution_hours,

    MIN(
        CASE
            WHEN IS_RESOLVED = 1
            THEN RESOLUTION_HOURS
        END
    ) AS minimum_resolution_hours,

    MAX(
        CASE
            WHEN IS_RESOLVED = 1
            THEN RESOLUTION_HOURS
        END
    ) AS maximum_resolution_hours

FROM dbo.fct_support_tickets
GROUP BY
    TICKET_YEAR,
    TICKET_MONTH
ORDER BY
    TICKET_YEAR,
    TICKET_MONTH;
