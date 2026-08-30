
  create or replace   view ANALYTICS_DB.DBT_DEV_staging.stg_customers
  
  
  
  
  as (
    select
    customer_id,
    first_name,
    last_name,
    email,
    cast(signup_date as date) as signup_date,
    region
from RAW_DB.ECOMMERCE.customers
  );

