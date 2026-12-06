SELECT product_id, product_name, product_unit, product_price, category_id, supplier_id FROM {{ ref('stg_products') }}
