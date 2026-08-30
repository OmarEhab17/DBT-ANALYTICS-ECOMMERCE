
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        region as value_field,
        count(*) as n_records

    from ANALYTICS_DB.DBT_DEV_marts.dim_customers
    group by region

)

select *
from all_values
where value_field not in (
    'NORTH_AMERICA','EUROPE','ASIA','SOUTH_AMERICA','AFRICA','OCEANIA'
)



  
  
      
    ) dbt_internal_test