SELECT trim(occupation_id)::int AS occupation_id, trim(name) AS occupation
FROM {{ source('bronze', 'occupations') }}
