{{ config(
    materialized='incremental',
    unique_key='order_id'
) }}

select distinct
    order_id,
    customer_id,
    payment_method,
    payment_amount,
    payment_date,
    payment_status
from {{ ref('stg_orders') }}

{% if is_incremental() %}

where payment_date >= (
    select coalesce(max(payment_date), '1900-01-01')
    from {{ this }}
)

{% endif %}