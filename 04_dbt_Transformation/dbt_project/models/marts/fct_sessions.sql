WITH sessions AS (

    SELECT *
    FROM {{ ref('stg_sessions') }}

),

final AS (

    SELECT
        session_id,
        user_id,
        duration_minutes,
        events_count,
        session_start,
        session_end,

        TO_DATE(session_start) AS session_date,

        YEAR(session_start) AS session_year,

        MONTH(session_start) AS session_month,

        DAY(session_start) AS session_day,

        DAYOFWEEK(session_start) AS session_day_of_week

    FROM sessions

)

SELECT *
FROM final