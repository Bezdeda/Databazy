SELECT
    categoryid::int AS category_id,
    trim(categoryname) AS category_name,
    trim(description) AS category_description
FROM {{ source('bronze', 'categories') }}
