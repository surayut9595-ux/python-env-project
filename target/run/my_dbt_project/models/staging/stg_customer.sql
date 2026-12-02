
  
  create view "northwind"."main_staging"."stg_customer__dbt_tmp" as (
    SELECT * FROM raw.customer
  );
