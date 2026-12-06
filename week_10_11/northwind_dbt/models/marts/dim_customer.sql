SELECT customer_id, customer_name,
    md5(jsonb_build_array(country)::text) AS country_id,
    md5(jsonb_build_array(country, city, postal_code)::text) AS city_id,
    md5(jsonb_build_array(country, city, postal_code, address)::text) AS address_id
FROM {{ ref('stg_customers') }}
