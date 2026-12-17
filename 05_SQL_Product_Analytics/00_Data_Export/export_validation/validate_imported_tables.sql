
USE SaaS_Product_Analytics;
GO

SELECT 'dim_users' AS table_name,
       COUNT(*) AS total_rows,
       COUNT(DISTINCT user_id) AS unique_ids
FROM dbo.dim_users

UNION ALL

SELECT 'fct_product_events',
       COUNT(*),
       COUNT(DISTINCT event_id)
FROM dbo.fct_product_events

UNION ALL

SELECT 'fct_sessions',
       COUNT(*),
       COUNT(DISTINCT session_id)
FROM dbo.fct_sessions

UNION ALL

SELECT 'fct_feature_usage',
       COUNT(*),
       COUNT(DISTINCT usage_id)
FROM dbo.fct_feature_usage

UNION ALL

SELECT 'fct_subscriptions',
       COUNT(*),
       COUNT(DISTINCT subscription_id)
FROM dbo.fct_subscriptions

UNION ALL

SELECT 'fct_payments',
       COUNT(*),
       COUNT(DISTINCT payment_id)
FROM dbo.fct_payments

UNION ALL

SELECT 'fct_support_tickets',
       COUNT(*),
       COUNT(DISTINCT ticket_id)
FROM dbo.fct_support_tickets;
