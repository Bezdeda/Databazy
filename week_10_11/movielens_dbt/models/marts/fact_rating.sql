{{ config(
    indexes=[
        {'columns': ['user_id']},
        {'columns': ['movie_id']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

SELECT
    r.rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::int AS date_id,
    TO_CHAR(r.rated_at, 'HH24MISS')::int AS time_id,
    r.rating,
    COUNT(*) OVER (PARTITION BY r.movie_id) AS rating_count,
    r.rating * 20 AS rating_percentage
FROM {{ ref('stg_ratings') }} r
