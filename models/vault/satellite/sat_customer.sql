{{ config(
    materialized='incremental',
    unique_key='customer_sat_key'
) }}

with source_data as (
    select
        -- Unique row hash combining hub key + all descriptive attributes
        md5(
            cast(c.customer_id as varchar) || '-' ||
            cast(c.name as varchar) || '-' ||
            cast(c.address as varchar) || '-' ||
            cast(c.nation_id as varchar) || '-' ||
            cast(c.phone as varchar) || '-' ||
            cast(c.account_balance as varchar) || '-' ||
            cast(c.market_segment as varchar)
        ) as customer_sat_key,
        md5(cast(c.customer_id as varchar)) as customer_hk,  -- reference to Hub
        c.name,
        c.address,
        c.nation_id,
        c.phone,
        c.account_balance,
        c.market_segment,
        current_timestamp() as load_ts,
        'stg_customer' as record_source
    from {{ ref('stg_customer') }} c
),

deduped as (
    select distinct * from source_data
)

select *
from deduped
{% if is_incremental() %}
    where customer_sat_key not in (select customer_sat_key from {{ this }})
{% endif %}
