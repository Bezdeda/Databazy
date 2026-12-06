SELECT category_id, category_name, category_description FROM {{ ref('stg_categories') }}
