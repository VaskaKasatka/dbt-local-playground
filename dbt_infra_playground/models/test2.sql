{{
    config(
        materialized='incremental'
    )
}}

select * from {{ ref('test') }}