
    

    create  table
      "northwind"."main_staging"."stg_order_details__dbt_tmp"
  
    
    as (
      SELECT
    'current' AS source_system,
    id AS order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    CAST(discount AS DOUBLE) AS discount,
    status_id,
    TRY_CAST(STRPTIME(SPLIT_PART(CAST(date_allocated AS VARCHAR), ' ', 1), '%m/%d/%Y') AS DATE) AS date_allocated,
    purchase_order_id,
    inventory_id
FROM raw.order_details
    );
    
  