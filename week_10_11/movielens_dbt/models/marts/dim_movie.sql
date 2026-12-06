SELECT m.movie_id, m.title, m.release_year, COALESCE(g.genre_name, 'Unknown') AS genre_name
FROM {{ ref('stg_movies') }} m
    LEFT JOIN (
        SELECT gm.movie_id, STRING_AGG(g.genre_name, ', ' ORDER BY g.genre_name) AS genre_name
        FROM {{ ref('stg_genres_movies') }} gm
        JOIN {{ ref('stg_genres') }} g ON gm.genre_id = g.genre_id
        GROUP BY gm.movie_id
    ) AS g ON m.movie_id = g.movie_id
