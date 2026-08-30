
  create or replace   view ANALYTICS_DB.DBT_DEV_staging.stg_products
  
  
  
  
  as (
    select
    product_id,
    product_name,
    category,
    cast(price as decimal(10,2)) as price,
    cast(is_active as boolean) as is_active
from RAW_DB.ECOMMERCE.products
  );

