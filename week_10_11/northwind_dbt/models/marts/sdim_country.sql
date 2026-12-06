SELECT DISTINCT md5(jsonb_build_array(country)::text) AS country_id, country FROM {{ ref('stg_customers') }}
