SELECT trim(education_id)::int AS education_id, trim(name) AS education_level
FROM {{ source('bronze', 'education_levels') }}
