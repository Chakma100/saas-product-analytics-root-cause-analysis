

-- Active User Analysis

SELECT
    COUNT(DISTINCT user_id) AS total_active_users
FROM dbo.fct_product_events;