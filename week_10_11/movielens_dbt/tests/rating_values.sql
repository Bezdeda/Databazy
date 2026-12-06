SELECT rating_id
FROM {{ ref('fact_rating') }}
WHERE rating IS NULL OR rating NOT BETWEEN 1 AND 5 OR rating_percentage <> rating * 20
