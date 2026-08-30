

select distinct
    order_id,
    customer_id,
    payment_method,
    payment_amount,
    payment_date,
    payment_status
from ANALYTICS_DB.DBT_DEV_staging.stg_orders



where payment_date >= (
    select coalesce(max(payment_date), '1900-01-01')
    from ANALYTICS_DB.DBT_DEV_marts.fct_payments
)

