
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select net_amount
from "northwind"."main_warehouse"."fact_sales"
where net_amount is null



  
  
      
    ) dbt_internal_test