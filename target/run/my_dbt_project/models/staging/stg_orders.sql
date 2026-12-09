
    

    create  table
      "northwind"."main_staging"."stg_orders__dbt_tmp"
  
    
    as (
      SELECT
    'current' AS source_system,
    id AS order_id,
    employee_id,
    customer_id,
    TRY_CAST(STRPTIME(SPLIT_PART(CAST(order_date AS VARCHAR), ' ', 1), '%m/%d/%Y') AS DATE) AS order_date,
    TRY_CAST(STRPTIME(SPLIT_PART(CAST(shipped_date AS VARCHAR), ' ', 1), '%m/%d/%Y') AS DATE) AS shipped_date,
    shipper_id,
    ship_name,
    ship_address,
    ship_city,
    ship_state_province,
    ship_zip_postal_code,
    ship_country_region,
    shipping_fee,
    taxes,
    payment_type,
    TRY_CAST(STRPTIME(SPLIT_PART(CAST(paid_date AS VARCHAR), ' ', 1), '%m/%d/%Y') AS DATE) AS paid_date,
    notes,
    tax_rate,
    tax_status_id,
    status_id AS order_status_id
FROM raw.orders
    );
    
  