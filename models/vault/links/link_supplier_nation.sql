{{ config(
    materialized='incremental',
    unique_key='supplier_nation_hk'
) }}

with source_data as (
    select
        md5(cast(s.supplier_id as varchar) || '-' || cast(s.nation_id as varchar)) as supplier_nation_hk,
        s.supplier_id,
        s.nation_id,
        current_timestamp() as load_ts,
        'stg_supplier' as record_source
    from {{ ref('stg_supplier') }} s
)

select *
from source_data
{% if is_incremental() %}
where supplier_nation_hk not in (select supplier_nation_hk from {{ this }})
{% endif %}
