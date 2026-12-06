SELECT trim(user_id)::int AS user_id,
       trim(first_name) AS first_name, trim(last_name) AS last_name,
       trim(age)::int AS age, initcap(trim(gender)) AS gender,
       trim(occupation_id)::int AS occupation_id, trim(education_id)::int AS education_id
FROM {{ source('bronze', 'users') }}
