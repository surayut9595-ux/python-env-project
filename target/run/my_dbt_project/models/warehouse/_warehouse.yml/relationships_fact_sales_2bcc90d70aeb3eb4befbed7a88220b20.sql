
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select employee_id as from_field
    from "northwind"."main_warehouse"."fact_sales"
    where employee_id is not null
),

parent as (
    select employee_id as to_field
    from "northwind"."main_warehouse"."dim_employee"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test