{{ config(
    materialized='incremental',
    unique_key='lineitem_part_hk'
) }}

with source_data as (
    select
        md5(cast(l.line_number as varchar) || '-' || cast(l.part_id as varchar)) as lineitem_part_hk,
        l.line_number,
        l.part_id,
        current_timestamp() as load_ts,
        'stg_lineitem' as record_source
    from {{ ref('stg_lineitem') }} l
)

select *
from source_data
{% if is_incremental() %}
where lineitem_part_hk not in (select lineitem_part_hk from {{ this }})
{% endif %}
