SELECT DISTINCT ordered_at::date AS date_id,
    extract(year FROM ordered_at)::int AS year,
    extract(week FROM ordered_at)::int AS iso_week,
    extract(isoyear FROM ordered_at)::int AS iso_year,
    date_trunc('month', ordered_at)::date AS month_start,
    extract(isodow FROM ordered_at)::int AS day_id,
    extract(month FROM ordered_at)::int AS month_id,
    extract(quarter FROM ordered_at)::int AS quarter_id
FROM {{ ref('stg_orders') }}
