SELECT 'missing_or_changed' AS issue, l.order_detail_id
FROM {{ ref('stg_order_details') }} AS l
LEFT JOIN {{ ref('fact_orders') }} AS f USING (order_detail_id)
WHERE f.order_detail_id IS NULL OR f.quantity IS DISTINCT FROM l.quantity OR f.quantity IS NULL OR f.quantity <= 0
UNION ALL
SELECT 'order_without_items' AS issue, o.order_id
FROM {{ ref('stg_orders') }} AS o
WHERE NOT EXISTS (SELECT 1 FROM {{ ref('fact_orders') }} AS f WHERE f.order_id = o.order_id)
