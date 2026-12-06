SELECT d.month_start, COUNT(*) AS rating_count, ROUND(AVG(f.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS f
JOIN {{ ref('dim_date') }} AS d USING (date_id)
GROUP BY d.month_start
