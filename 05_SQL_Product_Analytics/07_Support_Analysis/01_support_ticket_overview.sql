

-- Support Ticket Overview

SELECT
    COUNT(*) AS total_support_tickets,
    COUNT(DISTINCT USER_ID) AS unique_users,
    COUNT(DISTINCT CATEGORY) AS total_ticket_categories,
    COUNT(DISTINCT TICKET_STATUS) AS total_ticket_statuses,
    MIN(TICKET_DATE) AS first_ticket_date,
    MAX(TICKET_DATE) AS last_ticket_date,
    AVG(RESOLUTION_HOURS) AS average_resolution_hours
FROM dbo.fct_support_tickets;
