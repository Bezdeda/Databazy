SELECT COALESCE(c.country,'Neznáma') AS country,
    count(DISTINCT f.order_id) AS order_count
FROM {{ ref('fact_orders') }} AS f
JOIN {{ ref('dim_customer') }} AS u USING (customer_id)
JOIN {{ ref('sdim_country') }} AS c USING (country_id)
GROUP BY 1
