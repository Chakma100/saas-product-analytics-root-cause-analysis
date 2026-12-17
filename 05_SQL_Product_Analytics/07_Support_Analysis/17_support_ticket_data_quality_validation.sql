

-- Support Ticket Data Quality Validation

SELECT
    TICKET_STATUS,
    IS_RESOLVED,
    COUNT(*) AS total_tickets
FROM dbo.fct_support_tickets
GROUP BY
    TICKET_STATUS,
    IS_RESOLVED
ORDER BY
    TICKET_STATUS,
    IS_RESOLVED;
