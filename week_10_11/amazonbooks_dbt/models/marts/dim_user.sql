SELECT u.user_id, u.first_name, u.last_name, u.age, u.gender,
       o.occupation, e.education_level
FROM {{ ref('stg_users') }} AS u
LEFT JOIN {{ ref('stg_occupations') }} AS o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} AS e ON e.education_id = u.education_id
