SELECT c.category_name, sum(f.quantity) AS units,
    count(DISTINCT f.order_id) AS order_count
FROM {{ ref('fact_orders') }} AS f
JOIN {{ ref('dim_product') }} AS p USING (product_id)
JOIN {{ ref('sdim_category') }} AS c USING (category_id)
GROUP BY 1
