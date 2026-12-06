SELECT
    productid::int AS product_id,
    trim(productname) AS product_name,
    supplierid::int AS supplier_id,
    categoryid::int AS category_id,
    trim(unit) AS product_unit,
    price::numeric(12,2) AS product_price
FROM {{ source('bronze', 'products') }}
