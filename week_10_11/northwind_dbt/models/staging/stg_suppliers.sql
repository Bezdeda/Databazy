SELECT
    supplierid::int AS supplier_id,
    trim(suppliername) AS supplier_name,
    trim(address) AS address,
    trim(city) AS city,
    trim(postalcode) AS postal_code,
    trim(country) AS country
FROM {{ source('bronze', 'suppliers') }}
