{{ config(
    materialized='incremental',
    unique_key='supplier_sat_key'
) }}

with source_data as (
    select
        md5(
            cast(supplier_id as varchar) || '-' ||
            cast(name as varchar) || '-' ||
            cast(address as varchar) || '-' ||
            cast(nation_id as varchar) || '-' ||
            cast(phone as varchar) || '-' ||
            cast(account_balance as varchar) || '-' ||
            cast(comment as varchar)
        ) as supplier_sat_key,
        supplier_id,
        name,
        address,
        nation_id,
        phone,
        account_balance,
        comment,
        current_timestamp() as load_ts,
        'stg_supplier' as record_source
    from {{ ref('stg_supplier') }}
)

select *
from source_data
{% if is_incremental() %}
where supplier_sat_key not in (select supplier_sat_key from {{ this }})
{% endif %}
