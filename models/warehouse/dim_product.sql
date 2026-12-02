SELECT
    p.product_id,
    p.product_code,
    p.product_name,
    p.description,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.supplier_id,
    s.supplier_company
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_suppliers') }} s
    ON p.supplier_id = s.supplier_id
