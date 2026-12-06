SELECT DISTINCT md5(jsonb_build_array(country, city, postal_code)::text) AS city_id, city, postal_code FROM {{ ref('stg_customers') }}
