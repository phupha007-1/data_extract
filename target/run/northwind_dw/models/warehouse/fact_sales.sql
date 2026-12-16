
    

    create  table
      "northwind"."main_warehouse"."fact_sales__dbt_tmp"
  
    
    as (
      with order_details as (
    select * from "northwind"."main_staging"."stg_order_details"
    union all
    select * from "northwind"."main_staging"."stg_legacy_order_details"
),

orders as (
    select * from "northwind"."main_staging"."stg_orders"
    union all
    select * from "northwind"."main_staging"."stg_legacy_orders"
)

select
    -- คีย์ไป dimension (5 คอลัมน์)
    cast(strftime(o.order_date, '%Y%m%d') as integer) as order_date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    coalesce(ds.shipper_key, 0) as shipper_key,

    -- degenerate dimension (2 คอลัมน์)
    od.source_system,
    od.order_id,

    -- ตัววัด (4 คอลัมน์)
    od.quantity,
    od.unit_price,
    od.discount,
    od.quantity * od.unit_price * (1 - od.discount) as net_amount,

    -- รายละเอียดอื่น (7 คอลัมน์)
    od.status_id,
    od.date_allocated,
    od.purchase_order_id,
    od.inventory_id,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp
from order_details as od
inner join orders as o
    on od.source_system = o.source_system
    and od.order_id = o.order_id
inner join "northwind"."main_warehouse"."dim_customer" as dc
    on o.customer_id = dc.customer_id
inner join "northwind"."main_warehouse"."dim_employee" as de
    on o.employee_id = de.employee_id
inner join "northwind"."main_warehouse"."dim_product" as dp
    on od.product_id = dp.product_id
left join "northwind"."main_warehouse"."dim_shipper" as ds
    on o.shipper_id = ds.shipper_id
    );
    
  