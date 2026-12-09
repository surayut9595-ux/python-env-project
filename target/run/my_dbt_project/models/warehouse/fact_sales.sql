
    

    create  table
      "northwind"."main_warehouse"."fact_sales__dbt_tmp"
  
    
    as (
      -- grain: 1 แถว = สินค้า 1 รายการในใบสั่งซื้อ 1 ใบ
WITH order_details AS (
    SELECT * FROM "northwind"."main_staging"."stg_order_details"
    UNION ALL
    SELECT * FROM "northwind"."main_staging"."stg_legacy_order_details"
),
orders AS (
    SELECT * FROM "northwind"."main_staging"."stg_orders"
    UNION ALL
    SELECT * FROM "northwind"."main_staging"."stg_legacy_orders"
)
SELECT
    -- คีย์ไป dimension (5 คอลัมน์)
    CAST(STRFTIME(o.order_date, '%Y%m%d') AS INTEGER) AS order_date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    COALESCE(ds.shipper_key, 0) AS shipper_key,
    -- degenerate dimension (2 คอลัมน์)
    od.source_system,
    od.order_id,
    -- ตัววัด (4 คอลัมน์)
    od.quantity,
    od.unit_price,
    od.discount,
    (od.quantity * od.unit_price * (1 - COALESCE(od.discount, 0))) AS net_amount,
    -- รายละเอียดอื่น (7 คอลัมน์)
    od.status_id,
    od.date_allocated,
    od.purchase_order_id,
    od.inventory_id,
    o.shipped_date,
    o.paid_date,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM order_details od
INNER JOIN orders o
    ON od.order_id = o.order_id
    AND od.source_system = o.source_system
INNER JOIN "northwind"."main_warehouse"."dim_customer" dc
    ON o.customer_id = dc.customer_id
INNER JOIN "northwind"."main_warehouse"."dim_employee" de
    ON o.employee_id = de.employee_id
INNER JOIN "northwind"."main_warehouse"."dim_product" dp
    ON od.product_id = dp.product_id
LEFT JOIN "northwind"."main_warehouse"."dim_shipper" ds
    ON o.shipper_id = ds.shipper_id
    );
    
  