{{ config(
    materialized='incremental',
    unique_key='order_sat_key'
) }}

with source_data as (
    select
        md5(
            cast(order_id as varchar) || '-' ||
            cast(customer_id as varchar) || '-' ||
            cast(order_status as varchar) || '-' ||
            cast(total_price as varchar) || '-' ||
            cast(order_date as varchar) || '-' ||
            cast(order_priority as varchar) || '-' ||
            cast(clerk as varchar) || '-' ||
            cast(ship_priority as varchar) || '-' ||
            cast(comment as varchar)
        ) as order_sat_key,
        order_id,
        customer_id,
        order_status,
        total_price,
        order_date,
        order_priority,
        clerk,
        ship_priority,
        comment,
        current_timestamp() as load_ts,
        'stg_orders' as record_source
    from {{ ref('stg_orders') }}
)

select *
from source_data
{% if is_incremental() %}
where order_sat_key not in (select order_sat_key from {{ this }})
{% endif %}
