

-- Repeat Ticket Users by Ticket Category

WITH user_category_tickets AS (
    SELECT
        USER_ID,
        CATEGORY,
        COUNT(*) AS ticket_count
    FROM dbo.fct_support_tickets
    GROUP BY
        USER_ID,
        CATEGORY
)

SELECT
    CATEGORY,
    COUNT(*) AS users_with_repeat_tickets,
    SUM(ticket_count) AS total_tickets,
    CAST(
        AVG(CAST(ticket_count AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_tickets_per_user,
    MAX(ticket_count) AS maximum_tickets_by_one_user
FROM user_category_tickets
WHERE ticket_count > 1
GROUP BY CATEGORY
ORDER BY users_with_repeat_tickets DESC;
