
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  select *
from ANALYTICS_DB.DBT_DEV_marts.fct_payments
where payment_amount < 0
  
  
      
    ) dbt_internal_test