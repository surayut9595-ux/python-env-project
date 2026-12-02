
    

    create  table
      "northwind"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      SELECT
    shipper_id,
    shipper_company,
    last_name,
    first_name,
    email_address,
    job_title,
    business_phone,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region
FROM "northwind"."main_staging"."stg_shippers"
    );
    
  