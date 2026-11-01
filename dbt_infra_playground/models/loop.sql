{{
    config(
        materialized='table',
        alias = 'city_prices'
    )
}}

{% set city = ["Boston", "Moscow", "Kiev"] %}

select
id,
{% for c in city %}
    sum(case when city = '{{ c }}' then price end) as {{ c }}_sum {% if not loop.last %} , {% endif %}
{% endfor %}
from dbt_dev.orders_new
group by id