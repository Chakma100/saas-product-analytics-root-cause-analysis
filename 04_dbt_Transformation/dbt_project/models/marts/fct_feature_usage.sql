WITH feature_usage AS (

    SELECT *
    FROM {{ ref('stg_feature_usage') }}

),

final AS (

    SELECT
        usage_id,
        user_id,
        feature_name,
        usage_count,
        usage_date,

        YEAR(usage_date) AS usage_year,

        MONTH(usage_date) AS usage_month,

        DAY(usage_date) AS usage_day,

        DAYOFWEEK(usage_date) AS usage_day_of_week

    FROM feature_usage

)

SELECT *
FROM final