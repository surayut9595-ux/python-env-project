
  
  create view "northwind"."main"."stg_customer__dbt_tmp" as (
    SELECT * FROM raw.customer
  );
