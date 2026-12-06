SELECT
    customerid::int AS customer_id,
    trim(customername) AS customer_name,
    nullif(trim(address),
    '') AS address,
    nullif(trim(city),
    '') AS city,
    nullif(trim(postalcode),
    '') AS postal_code,
    nullif(trim(country),
    '') AS country
FROM {{ source('bronze', 'customers') }}
