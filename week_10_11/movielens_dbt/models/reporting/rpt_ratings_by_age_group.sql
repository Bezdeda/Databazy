SELECT
    u.age_group,
    COUNT(*) AS rating_count,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS r
JOIN {{ ref('dim_user') }} AS u ON u.user_id = r.user_id
GROUP BY u.age_group
