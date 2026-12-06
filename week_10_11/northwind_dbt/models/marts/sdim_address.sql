SELECT DISTINCT md5(jsonb_build_array(country, city, postal_code, address)::text) AS address_id, address FROM {{ ref('stg_customers') }}
