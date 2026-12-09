
    

    create  table
      "northwind"."main_warehouse"."dim_employee__dbt_tmp"
  
    
    as (
      SELECT
    ROW_NUMBER() OVER (ORDER BY employee_id) AS employee_key,
    employee_id,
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
FROM "northwind"."main_staging"."stg_employees"
    );
    
  