
-- Support Ticket Analysis by Company Size

SELECT
    u.COMPANY_SIZE,
    COUNT(*) AS total_tickets,

    COUNT(DISTINCT s.USER_ID) AS unique_users,

    SUM(
        CASE WHEN s.IS_RESOLVED = 1 THEN 1 ELSE 0 END
    ) AS resolved_tickets,

    CAST(
        SUM(CASE WHEN s.IS_RESOLVED = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS resolution_rate,

    AVG(
        CASE
            WHEN s.IS_RESOLVED = 1
            THEN s.RESOLUTION_HOURS
        END
    ) AS average_resolution_hours

FROM dbo.fct_support_tickets AS s
INNER JOIN dbo.dim_users AS u
    ON s.USER_ID = u.USER_ID

GROUP BY u.COMPANY_SIZE
ORDER BY total_tickets DESC;
