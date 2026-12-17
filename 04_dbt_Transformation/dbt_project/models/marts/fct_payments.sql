WITH payments AS (

    SELECT *
    FROM {{ ref('stg_payments') }}

),

final AS (

    SELECT
        payment_id,
        user_id,
        amount,
        payment_method,
        payment_status,
        payment_date,

        YEAR(payment_date) AS payment_year,

        MONTH(payment_date) AS payment_month,

        DAY(payment_date) AS payment_day,

        DAYOFWEEK(payment_date) AS payment_day_of_week,

        CASE
            WHEN payment_status = 'successful' THEN TRUE
            ELSE FALSE
        END AS is_successful_payment

    FROM payments

)

SELECT *
FROM final