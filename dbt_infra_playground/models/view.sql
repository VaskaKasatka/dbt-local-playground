{{
    config(
        materialized='view'
    )
}}

select id, count(*) as cnt
from dbt_dev.orders_new
group by id
order by cnt desc