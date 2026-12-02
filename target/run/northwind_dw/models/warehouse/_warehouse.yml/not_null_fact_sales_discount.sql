
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select discount
from "northwind"."main_warehouse"."fact_sales"
where discount is null



  
  
      
    ) dbt_internal_test