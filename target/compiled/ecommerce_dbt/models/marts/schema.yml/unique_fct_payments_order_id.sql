
    
    

select
    order_id as unique_field,
    count(*) as n_records

from ANALYTICS_DB.DBT_DEV_marts.fct_payments
where order_id is not null
group by order_id
having count(*) > 1


