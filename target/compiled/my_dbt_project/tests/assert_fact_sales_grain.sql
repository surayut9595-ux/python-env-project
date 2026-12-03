SELECT
    source_system,
    order_id,
    product_key,
    COUNT(*) AS n
FROM "northwind"."main_warehouse"."fact_sales"
GROUP BY source_system, order_id, product_key
HAVING COUNT(*) > 1