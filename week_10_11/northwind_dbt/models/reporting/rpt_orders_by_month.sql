SELECT d.month_start, count(DISTINCT f.order_id) AS order_count,
    sum(f.quantity) AS units
FROM {{ ref('fact_orders') }} AS f
JOIN {{ ref('dim_date') }} AS d USING (date_id)
GROUP BY d.month_start
