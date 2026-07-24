{{ config(materialized='table') }}

select
    customer_id,
    count(*) as total_orders,
    count(*) filter (where status = 'completed') as completed_orders,
    sum(amount) filter (where status = 'completed') as total_revenue,
    min(created_at) as first_order_date,
    max(created_at) as last_order_date
from {{ ref('stg_orders') }}
group by customer_id
order by customer_id