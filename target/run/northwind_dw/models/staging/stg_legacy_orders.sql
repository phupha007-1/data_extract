
  
  create view "northwind"."main_staging"."stg_legacy_orders__dbt_tmp" as (
    select
    'legacy' as source_system,
    id as order_id,
    customer_id,
    employee_id,
    shipper_id,
    order_date,
    shipped_date,
    paid_date,
    payment_type,
    shipping_fee,
    status_id as order_status_id
from "northwind"."raw"."legacy_orders"
  );
