SELECT r.rating_id, b.isbn, u.user_id, d.date_id, r.rated_at, r.rating
FROM {{ ref('stg_ratings') }} AS r
LEFT JOIN {{ ref('dim_book') }} AS b ON b.isbn = r.isbn
LEFT JOIN {{ ref('dim_user') }} AS u ON u.user_id = r.user_id
LEFT JOIN {{ ref('dim_date') }} AS d ON d.date_id = r.rated_at::date
