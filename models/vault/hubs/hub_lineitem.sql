-- models/vault/hubs/hub_lineitem.sql
{{ config(
    materialized='incremental',
    unique_key='lineitem_hk'
) }}

with source_data as (
    select
        md5(cast(order_id as varchar) || '-' || cast(part_id as varchar) || '-' || cast(line_number as varchar)) as lineitem_hk,
        order_id,
        part_id,
        line_number,
        current_timestamp() as load_ts,
        'stg_lineitem' as record_source
    from {{ ref('stg_lineitem') }}
)

select *
from source_data
{% if is_incremental() %}
  where lineitem_hk not in (select lineitem_hk from {{ this }})
{% endif %}
