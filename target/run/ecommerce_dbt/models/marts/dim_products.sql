
  
    

create or replace transient table ANALYTICS_DB.DBT_DEV_marts.dim_products
    
    
    
    
    

    as (select
    product_id,
    product_name,
    category,
    price,
    is_active
from ANALYTICS_DB.DBT_DEV_staging.stg_products
    )
;


  