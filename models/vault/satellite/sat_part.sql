{{ config(
    materialized='incremental',
    unique_key='part_sat_key'
) }}

with source_data as (
    select
        md5(
            cast(part_id as varchar) || '-' ||
            cast(name as varchar) || '-' ||
            cast(manufacturer as varchar) || '-' ||
            cast(brand as varchar) || '-' ||
            cast(type as varchar) || '-' ||
            cast(size as varchar) || '-' ||
            cast(container as varchar) || '-' ||
            cast(retail_price as varchar) || '-' ||
            cast(comment as varchar)
        ) as part_sat_key,
        part_id,
        name,
        manufacturer,
        brand,
        type,
        size,
        container,
        retail_price,
        comment,
        current_timestamp() as load_ts,
        'stg_part' as record_source
    from {{ ref('stg_part') }}
)

select *
from source_data
{% if is_incremental() %}
where part_sat_key not in (select part_sat_key from {{ this }})
{% endif %}
