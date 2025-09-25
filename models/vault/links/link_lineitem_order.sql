{{ config(
    materialized='incremental',
    unique_key='order_lineitem_hk'
) }}

with source_data as (
    select
        md5(cast(o.order_id as varchar) || '-' || cast(l.line_number as varchar)) as order_lineitem_hk,
        o.order_id,
        l.line_number,
        l.part_id,
        current_timestamp() as load_ts,
        'stg_lineitem' as record_source
    from {{ ref('stg_orders') }} o
    join {{ ref('stg_lineitem') }} l
        on o.order_id = l.order_id
)

select *
from source_data
{% if is_incremental() %}
  where order_lineitem_hk not in (select order_lineitem_hk from {{ this }})
{% endif %}
