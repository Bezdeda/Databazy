SELECT supplier_id, supplier_name, address, city, postal_code, country FROM {{ ref('stg_suppliers') }}
