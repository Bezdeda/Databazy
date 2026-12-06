SELECT
    orderid::int AS order_id,
    customerid::int AS customer_id,
    employeeid::int AS employee_id,
    orderdate::timestamp AS ordered_at,
    shipperid::int AS shipper_id
FROM {{ source('bronze', 'orders') }}
