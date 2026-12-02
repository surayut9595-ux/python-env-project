# Project Criteria: Northwind Data Warehouse (dbt + DuckDB)

## 1. Staging Layer (`main_staging`)
Materialized as **tables** in schema `main_staging` (9 models):
- `stg_customer`: Customer master records from `raw.customer`.
- `stg_employees`: Employee records (`id` renamed to `employee_id`).
- `stg_suppliers`: Supplier records (`id` renamed to `supplier_id`, `company` renamed to `supplier_company`).
- `stg_shippers`: Shipper records (`id` renamed to `shipper_id`, `company` renamed to `shipper_company`).
- `stg_products`: Product catalog from `raw.products`.
- `stg_orders`: Current orders (`source_system = 'current'`, `id` renamed to `order_id`, dates cast to `DATE`).
- `stg_order_details`: Current order line items (`source_system = 'current'`, `id` renamed to `order_detail_id`, `discount` cast to `DOUBLE`, `date_allocated` cast to `DATE`).
- `stg_legacy_orders`: Historical orders (`source_system = 'legacy'`, `id` renamed to `order_id`, dates cast to `DATE`).
- `stg_legacy_order_details`: Historical order line items (`source_system = 'legacy'`, `id` renamed to `order_detail_id`, `discount` cast to `DOUBLE`, `date_allocated` cast to `DATE`).

## 2. Warehouse Layer (`main_warehouse`)
Materialized as **tables** in schema `main_warehouse` (6 models + 1 YAML test file):
- `dim_customer`: Deduplicated customer dimension (`customer_id` primary key).
- `dim_employee`: Employee dimension (`employee_id` primary key).
- `dim_product`: Product dimension enriched with `supplier_company` (`product_id` primary key).
- `dim_shipper`: Shipper dimension (`shipper_id` primary key).
- `dim_date`: Date dimension covering calendar attributes (`date_id` primary key).
- `fact_sales`: Unified sales fact table combining current and legacy orders & order details, including `total_amount`.
- `_warehouse.yml`: Data quality tests (`unique`, `not_null`, and `relationships`) for all warehouse models.

## 3. Verification
- `dbt run --profiles-dir .` completes with 15/15 models passing.
- `dbt test --profiles-dir .` completes with 15/15 data tests passing.
