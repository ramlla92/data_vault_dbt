{{ config(
    materialized='incremental',
    unique_key='order_hk'
) }}

-- Hub: Order
with source_data as (

    select
        -- Hash Key for the order
        md5(cast(order_id as varchar)) as order_hk,
        
        -- Business Key
        order_id,
        
        -- Load timestamp and source
        current_timestamp() as load_ts,
        'stg_orders' as record_source

    from {{ ref('stg_orders') }}
)

select *
from source_data
{% if is_incremental() %}
where order_hk not in (select order_hk from {{ this }})
{% endif %}
