SELECT DISTINCT ordered_at::time AS time_id,
    extract(hour FROM ordered_at)::int AS hour_id,
    extract(minute FROM ordered_at)::int AS minute,
    extract(second FROM ordered_at)::int AS second,
    to_char(ordered_at,'AM') AS am_pm,
    CASE WHEN extract(hour FROM ordered_at) < 6 THEN 1
         WHEN extract(hour FROM ordered_at) < 12 THEN 2
         WHEN extract(hour FROM ordered_at) < 18 THEN 3 ELSE 4 END AS part_id
FROM {{ ref('stg_orders') }}
