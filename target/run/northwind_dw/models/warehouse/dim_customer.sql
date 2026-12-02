
    

    create  table
      "northwind"."main_warehouse"."dim_customer__dbt_tmp"
  
    
    as (
      select
    state_province,
    zip_postal_code,
    country_region,
    web_page,
    notes,
    attachments,
    current_timestamp as insertion_timestamp
from "northwind"."main_staging"."stg_customers"
    );
    
  