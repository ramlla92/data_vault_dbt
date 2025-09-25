{{ config(
    materialized='incremental',
    unique_key='customer_nation_hk'
) }}

with source_data as (
    select
        md5(cast(c.customer_id as varchar) || '-' || cast(c.nation_id as varchar)) as customer_nation_hk,
        c.customer_id,
        c.nation_id,
        current_timestamp() as load_ts,
        'stg_customer' as record_source
    from {{ ref('stg_customer') }} c
)

select *
from source_data
{% if is_incremental() %}
where customer_nation_hk not in (select customer_nation_hk from {{ this }})
{% endif %}
