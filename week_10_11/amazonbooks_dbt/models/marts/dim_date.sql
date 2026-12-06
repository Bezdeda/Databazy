SELECT DISTINCT rated_at::date AS date_id,
       EXTRACT(YEAR FROM rated_at)::int AS year,
       EXTRACT(MONTH FROM rated_at)::int AS month,
       DATE_TRUNC('month', rated_at)::date AS month_start
FROM {{ ref('stg_ratings') }}
