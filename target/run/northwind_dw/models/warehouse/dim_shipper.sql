
    

    create  table
      "northwind"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      with unknown_shipper as (
    select
        0 as shipper_key,
        null::bigint as shipper_id,
        'Unknown' as shipper_company,
        current_timestamp as insertion_timestamp
),

shippers as (
    select
        row_number() over (order by shipper_id) as shipper_key,
        shipper_id,
        shipper_company,
        current_timestamp as insertion_timestamp
    from "northwind"."main_staging"."stg_shippers"
)

select * from unknown_shipper
union all
select * from shippers
    );
    
  