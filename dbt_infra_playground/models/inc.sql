{{
    config(
        materialized='incremental',
        alias = 'inc_new'
    )
}}

select id, item, city
from dbt_dev.orders_new
where id < 10