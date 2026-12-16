
    

    create  table
      "northwind"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      select
    row_number() over (order by shipper_id) as shipper_key,
    shipper_id,
    shipper_company,
    current_timestamp as insertion_timestamp
from "northwind"."main_staging"."stg_shippers"

union all

select
    0 as shipper_key,
    null as shipper_id,
    'Unknown' as shipper_company,
    current_timestamp as insertion_timestamp
    );
    
  