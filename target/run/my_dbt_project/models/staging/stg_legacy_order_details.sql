
    

    create  table
      "northwind"."main_staging"."stg_legacy_order_details__dbt_tmp"
  
    
    as (
      SELECT
    'legacy' AS source_system,
    id AS order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    CAST(discount AS DOUBLE) AS discount,
    status_id,
    TRY_CAST(STRPTIME(SPLIT_PART(CAST(date_allocated AS VARCHAR), ' ', 1), '%m/%d/%Y') AS DATE) AS date_allocated,
    TRY_CAST(purchase_order_id AS BIGINT) AS purchase_order_id,
    TRY_CAST(inventory_id AS BIGINT) AS inventory_id
FROM raw.legacy_order_details
    );
    
  