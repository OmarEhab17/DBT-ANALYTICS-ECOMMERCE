
  
    

create or replace transient table ANALYTICS_DB.DBT_DEV_marts.dim_customers
    
    
    
    
    

    as (select
    customer_id,
    first_name,
    last_name,
    email,
    signup_date,
    region
from ANALYTICS_DB.DBT_DEV_staging.stg_customers
    )
;


  