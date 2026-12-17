

-- Support Analysis Summary

SELECT
    COUNT(*) AS total_tickets,

    COUNT(DISTINCT USER_ID) AS unique_users,

    SUM(CASE WHEN IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        AS resolved_tickets,

    SUM(CASE WHEN IS_RESOLVED = 0 THEN 1 ELSE 0 END)
        AS unresolved_tickets,

    CAST(
        SUM(CASE WHEN IS_RESOLVED = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS resolution_rate,

    CAST(
        SUM(CASE WHEN IS_RESOLVED = 0 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS unresolved_rate,

    COUNT(DISTINCT CATEGORY) AS total_categories,

    COUNT(DISTINCT PRIORITY) AS total_priorities,

    CAST(
        AVG(
            CASE
                WHEN IS_RESOLVED = 1 THEN RESOLUTION_HOURS
            END
        )
        AS DECIMAL(10,2)
    ) AS average_resolution_hours,

    MIN(TICKET_DATE) AS first_ticket_date,

    MAX(TICKET_DATE) AS last_ticket_date

FROM dbo.fct_support_tickets;
