
USE SaaS_Product_Analytics;
GO

-- Subscription Analysis Summary

WITH SubscriptionSummary AS (

    -- 1. Overall Subscription Performance

    SELECT
        'Overall' AS analysis_type,
        'All Users' AS segment,
        COUNT(*) AS total_subscriptions,

        SUM(CASE WHEN SUBSCRIPTION_STATUS = 'active'
            THEN 1 ELSE 0 END) AS active_subscriptions,

        SUM(CASE WHEN SUBSCRIPTION_STATUS = 'canceled'
            THEN 1 ELSE 0 END) AS canceled_subscriptions,

        SUM(CASE WHEN SUBSCRIPTION_STATUS = 'past due'
            THEN 1 ELSE 0 END) AS past_due_subscriptions,

        CAST(AVG(MONTHLY_PRICE) AS DECIMAL(10,2))
            AS average_monthly_price

    FROM dbo.fct_subscriptions

    UNION ALL

    -- 2. Subscription by User Type

    SELECT
        'User Type',
        u.USER_TYPE,
        COUNT(*),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'active'
            THEN 1 ELSE 0 END),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'canceled'
            THEN 1 ELSE 0 END),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'past due'
            THEN 1 ELSE 0 END),

        CAST(AVG(s.MONTHLY_PRICE) AS DECIMAL(10,2))

    FROM dbo.fct_subscriptions s
    INNER JOIN dbo.dim_users u
        ON s.USER_ID = u.USER_ID

    GROUP BY u.USER_TYPE

    UNION ALL

    -- 3. Subscription by Country

    SELECT
        'Country',
        u.COUNTRY,
        COUNT(*),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'active'
            THEN 1 ELSE 0 END),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'canceled'
            THEN 1 ELSE 0 END),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'past due'
            THEN 1 ELSE 0 END),

        CAST(AVG(s.MONTHLY_PRICE) AS DECIMAL(10,2))

    FROM dbo.fct_subscriptions s
    INNER JOIN dbo.dim_users u
        ON s.USER_ID = u.USER_ID

    GROUP BY u.COUNTRY

    UNION ALL

    -- 4. Subscription by Company Size

    SELECT
        'Company Size',
        u.COMPANY_SIZE,
        COUNT(*),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'active'
            THEN 1 ELSE 0 END),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'canceled'
            THEN 1 ELSE 0 END),

        SUM(CASE WHEN s.SUBSCRIPTION_STATUS = 'past due'
            THEN 1 ELSE 0 END),

        CAST(AVG(s.MONTHLY_PRICE) AS DECIMAL(10,2))

    FROM dbo.fct_subscriptions s
    INNER JOIN dbo.dim_users u
        ON s.USER_ID = u.USER_ID

    GROUP BY u.COMPANY_SIZE
)

SELECT *
FROM SubscriptionSummary

ORDER BY
    CASE analysis_type
        WHEN 'Overall' THEN 1
        WHEN 'User Type' THEN 2
        WHEN 'Country' THEN 3
        WHEN 'Company Size' THEN 4
        ELSE 5
    END,
    segment;
