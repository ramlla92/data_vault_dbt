{{ config(
    materialized='incremental',
    unique_key='nation_hk'
) }}

with source_data as (
    select
        md5(cast(nation_id as varchar)) as nation_hk,
        nation_id,
        current_timestamp() as load_ts,
        'stg_nation' as record_source
    from {{ ref('stg_nation') }}
)

select *
from source_data
{% if is_incremental() %}
where nation_hk not in (select nation_hk from {{ this }})
{% endif %}
