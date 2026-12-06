SELECT
    shipperid::int AS shipper_id,
    trim(shippername) AS shipper_name,
    trim(phone) AS phone
FROM {{ source('bronze', 'shippers') }}
