select
    customer_id,
    first_name,
    last_name,
    email,
    signup_date,
    region
from {{ ref('stg_customers') }}