WITH times AS (
    SELECT DISTINCT DATE_TRUNC('second', rated_at)::time AS rated_time
    FROM {{ ref('stg_ratings') }}
)
SELECT
    EXTRACT(HOUR FROM rated_time)::int * 10000
        + EXTRACT(MINUTE FROM rated_time)::int * 100
        + EXTRACT(SECOND FROM rated_time)::int AS time_id,
    rated_time,
    EXTRACT(HOUR FROM rated_time)::int AS hour,
    EXTRACT(MINUTE FROM rated_time)::int AS minute,
    EXTRACT(SECOND FROM rated_time)::int AS second,
    CASE
        WHEN rated_time < TIME '12:00' THEN 'Morning'
        WHEN rated_time < TIME '18:00' THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_of_day
FROM times
