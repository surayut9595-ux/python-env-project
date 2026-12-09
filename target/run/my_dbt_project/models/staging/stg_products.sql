
    

    create  table
      "northwind"."main_staging"."stg_products__dbt_tmp"
  
    
    as (
      SELECT
    id AS product_id,
    TRY_CAST(SPLIT_PART(CAST(supplier_ids AS VARCHAR), ';', 1) AS BIGINT) AS supplier_id,
    product_code,
    product_name,
    description,
    standard_cost,
    list_price,
    reorder_level,
    target_level,
    quantity_per_unit,
    CAST(discontinued AS BOOLEAN) AS discontinued,
    minimum_reorder_quantity,
    REPLACE(category, 'Dairy `dl_northwind`.`products`', 'Dairy products') AS category,
    attachments
FROM raw.products
    );
    
  