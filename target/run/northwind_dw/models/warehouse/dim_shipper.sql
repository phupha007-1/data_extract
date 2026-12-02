
    

    create  table
      "northwind"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      select
    0 as shipper_key,
    null::bigint as shipper_id,
    'Unknown' as shipper_company,
    current_timestamp as insertion_timestamp

union all

select
    row_number() over (order by shipper_id) as shipper_key,
    shipper_id,
    shipper_company,
    current_timestamp as insertion_timestamp
from "northwind"."main_staging"."stg_shippers"
    );
    
  