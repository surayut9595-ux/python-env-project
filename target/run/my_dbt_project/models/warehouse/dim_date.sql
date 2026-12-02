
    

    create  table
      "northwind"."main_warehouse"."dim_date__dbt_tmp"
  
    
    as (
      WITH date_spine AS (
    SELECT UNNEST(GENERATE_SERIES(DATE '2006-01-01', DATE '2006-12-31', INTERVAL '1 day'))::DATE AS full_date
)
SELECT
    CAST(STRFTIME(full_date, '%Y%m%d') AS INTEGER) AS date_id,
    full_date,
    EXTRACT(YEAR FROM full_date) AS year,
    EXTRACT(QUARTER FROM full_date) AS quarter,
    EXTRACT(MONTH FROM full_date) AS month,
    STRFTIME(full_date, '%B') AS month_name,
    EXTRACT(DAY FROM full_date) AS day,
    EXTRACT(DOW FROM full_date) AS day_of_week,
    STRFTIME(full_date, '%A') AS day_name,
    CASE WHEN EXTRACT(DOW FROM full_date) IN (0, 6) THEN TRUE ELSE FALSE END AS is_weekend
FROM date_spine
    );
    
  