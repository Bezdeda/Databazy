SELECT COALESCE(u.education_level, 'Unknown') AS education_level,
       COUNT(*) AS rating_count, ROUND(AVG(f.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS f
JOIN {{ ref('dim_user') }} AS u USING (user_id)
GROUP BY 1
