SELECT COALESCE(b.publisher, 'Unknown') AS publisher,
       COUNT(*) AS rating_count, ROUND(AVG(f.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS f
JOIN {{ ref('dim_book') }} AS b USING (isbn)
GROUP BY 1
