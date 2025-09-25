{{ config(
    materialized='incremental',
    unique_key='part_hk'
) }}

with source_data as (
    select
        md5(cast(part_id as varchar)) as part_hk,
        part_id,
        current_timestamp() as load_ts,
        'stg_part' as record_source
    from {{ ref('stg_part') }}
)

select *
from source_data
{% if is_incremental() %}
where part_hk not in (select part_hk from {{ this }})
{% endif %}
