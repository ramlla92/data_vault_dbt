{{ config(
    materialized='incremental',
    unique_key='supplier_hk'
) }}

with source_data as (
    select
        md5(cast(supplier_id as varchar)) as supplier_hk,
        supplier_id,
        current_timestamp() as load_ts,
        'stg_supplier' as record_source
    from {{ ref('stg_supplier') }}
)

select *
from source_data
{% if is_incremental() %}
where supplier_hk not in (select supplier_hk from {{ this }})
{% endif %}
