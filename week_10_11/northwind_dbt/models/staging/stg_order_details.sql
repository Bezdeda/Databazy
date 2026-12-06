SELECT
    orderdetailid::int AS order_detail_id,
    orderid::int AS order_id,
    productid::int AS product_id,
    quantity::int AS quantity
FROM {{ source('bronze', 'order_details') }}
