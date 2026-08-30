
  create or replace   view ANALYTICS_DB.DBT_DEV_staging.stg_orders
  
  
  
  
  as (
    select
cast(order_id as integer) as order_id,
cast(customer_id as integer) as customer_id,
cast(order_date as date) as order_date,
status,
cast(product_id as integer) as product_id,
cast(quantity as integer) as quantity,
cast(unit_price as decimal(10, 2)) as unit_price,

quantity * unit_price
 as line_total,
payment_method,
cast(payment_amount as decimal(10, 2)) as payment_amount,
cast(payment_date as date) as payment_date,
payment_status

from RAW_DB.ECOMMERCE.orders
  );

