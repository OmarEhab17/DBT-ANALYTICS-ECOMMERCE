select *
from {{ ref('fct_payments') }}
where payment_amount < 0