SELECT
    DATE_TRUNC('month', d.rated_at::timestamp)::date AS rating_month,
    COUNT(*) AS rating_count,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS r
JOIN {{ ref('dim_date') }} AS d ON d.date_id = r.date_id
GROUP BY DATE_TRUNC('month', d.rated_at::timestamp)::date
