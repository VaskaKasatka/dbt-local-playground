select
    {{ dbt_utils.generate_surrogate_key(['order_id', 'customer_id']) }} as order_surrogate_key,
    order_id,
    customer_id,
    status,
    amount::numeric as amount,
    created_at::date as created_at
from {{ ref('raw_orders') }}