{{
    config(
        materialized='table'
    )
}}

select * from orders_new
{% if is_incremental %}
where id > 5
{% endif %}