
    

    create  table
      "northwind"."main_warehouse"."dim_customer__dbt_tmp"
  
    
    as (
      SELECT DISTINCT
    id AS customer_id,
    company,
    last_name,
    first_name,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email_address,
    job_title,
    business_phone,
    home_phone,
    mobile_phone,
    fax_number,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region
FROM "northwind"."main_staging"."stg_customer"
    );
    
  