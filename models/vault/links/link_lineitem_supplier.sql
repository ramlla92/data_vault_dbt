{{ config(
    materialized='incremental',
    unique_key='lineitem_supplier_hk'
) }}

with source_data as (
    select
        md5(cast(l.line_number as varchar) || '-' || cast(l.supplier_id as varchar)) as lineitem_supplier_hk,
        l.line_number,
        l.supplier_id,
        current_timestamp() as load_ts,
        'stg_lineitem' as record_source
    from {{ ref('stg_lineitem') }} l
)

select *
from source_data
{% if is_incremental() %}
where lineitem_supplier_hk not in (select lineitem_supplier_hk from {{ this }})
{% endif %}
