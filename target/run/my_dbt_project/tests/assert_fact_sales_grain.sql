
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT
    source_system,
    order_id,
    product_key,
    COUNT(*) AS n
FROM "northwind"."main_warehouse"."fact_sales"
GROUP BY source_system, order_id, product_key
HAVING COUNT(*) > 1
  
  
      
    ) dbt_internal_test