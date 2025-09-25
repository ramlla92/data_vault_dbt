{{ config(
    materialized='incremental',
    unique_key='customer_hk'
) }}

with source_data as (
    select
        md5(cast(customer_id as varchar)) as customer_hk,  -- hash key
        customer_id,                                       -- business key
        current_timestamp() as load_ts,
        'stg_customer' as record_source
    from {{ ref('stg_customer') }}
)

select *
from source_data
{% if is_incremental() %}
where customer_hk not in (select customer_hk from {{ this }})
{% endif %}
