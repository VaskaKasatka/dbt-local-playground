{{
    config(
        materialized='table'
    )
}}

select * from dbt_dev.orders_new
where id > 10