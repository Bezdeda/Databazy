SELECT rating_id, trim(isbn) AS isbn, trim(user_id)::int AS user_id,
       trim(rating)::numeric AS rating, trim(rated_at)::timestamp AS rated_at
FROM {{ source('bronze', 'ratings') }}
