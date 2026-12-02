
  
  create view "northwind"."main_staging"."stg_orders__dbt_tmp" as (
    select
    'current'                                             as source_system,
    id                                                    as order_id,
    customer_id,
    employee_id,
    shipper_id,
    cast(strptime(order_date,   '%m/%d/%Y %H:%M:%S') as date) as order_date,
    cast(strptime(shipped_date, '%m/%d/%Y %H:%M:%S') as date) as shipped_date,
    cast(strptime(paid_date,    '%m/%d/%Y %H:%M:%S') as date) as paid_date,
    payment_type,
    shipping_fee,
    status_id                                             as order_status_id
from "northwind"."raw"."orders"
  );
