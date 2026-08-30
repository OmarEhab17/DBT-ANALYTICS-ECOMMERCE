{% snapshot customers_snapshot %}

{{
config(
target_schema='snapshots',
unique_key='customer_id',
strategy='check',
check_cols=['email', 'region']
)
}}

select
customer_id,
first_name,
last_name,
email,
signup_date,
region

from {{ source('raw', 'customers') }}

{% endsnapshot %}
