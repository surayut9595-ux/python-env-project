
    

    create  table
      "northwind"."main_warehouse"."dim_customer__dbt_tmp"
  
    
    as (
      WITH dedup_customer AS (
    SELECT *
    FROM "northwind"."main_staging"."stg_customer"
    QUALIFY ROW_NUMBER() OVER (PARTITION BY id ORDER BY id) = 1
)
SELECT
    ROW_NUMBER() OVER (ORDER BY id) AS customer_key,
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
    country_region,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM dedup_customer
    );
    
  