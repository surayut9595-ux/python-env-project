
    

    create  table
      "northwind"."main_warehouse"."fact_sales__dbt_tmp"
  
    
    as (
      WITH all_orders AS (
    SELECT * FROM "northwind"."main_staging"."stg_orders"
    UNION ALL
    SELECT * FROM "northwind"."main_staging"."stg_legacy_orders"
),
all_order_details AS (
    SELECT * FROM "northwind"."main_staging"."stg_order_details"
    UNION ALL
    SELECT * FROM "northwind"."main_staging"."stg_legacy_order_details"
)
SELECT
    od.source_system,
    od.order_detail_id,
    o.order_id,
    o.customer_id,
    o.employee_id,
    od.product_id,
    o.shipper_id,
    CAST(STRFTIME(o.order_date, '%Y%m%d') AS INTEGER) AS order_date_id,
    CAST(STRFTIME(o.shipped_date, '%Y%m%d') AS INTEGER) AS shipped_date_id,
    CAST(STRFTIME(o.paid_date, '%Y%m%d') AS INTEGER) AS paid_date_id,
    o.order_date,
    o.shipped_date,
    o.paid_date,
    od.quantity,
    od.unit_price,
    od.discount,
    (od.quantity * od.unit_price * (1 - COALESCE(od.discount, 0))) AS total_amount,
    o.shipping_fee,
    o.taxes,
    o.payment_type,
    o.order_status_id
FROM all_order_details od
INNER JOIN all_orders o
    ON od.order_id = o.order_id
    AND od.source_system = o.source_system
    );
    
  