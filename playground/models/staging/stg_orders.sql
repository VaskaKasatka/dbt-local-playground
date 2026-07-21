select
    order_id,
    customer_id,
    status,
    amount::numeric as amount,
    created_at::date as created_at
from {{ ref('raw_orders') }}