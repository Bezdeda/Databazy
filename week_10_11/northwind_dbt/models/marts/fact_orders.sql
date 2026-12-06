SELECT l.order_detail_id, o.order_id, o.customer_id, o.employee_id, o.shipper_id,
    o.ordered_at::date AS date_id, o.ordered_at::time AS time_id,
    l.product_id, l.quantity, p.product_price,
    l.quantity * p.product_price AS catalog_value
FROM {{ ref('stg_order_details') }} AS l
JOIN {{ ref('stg_orders') }} AS o ON o.order_id = l.order_id
JOIN {{ ref('dim_product') }} AS p ON p.product_id = l.product_id
