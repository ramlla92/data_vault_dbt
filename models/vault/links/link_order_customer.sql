-- models/vault/links/link_order_customer.sql
{{ config(
    materialized='incremental',
    unique_key='order_customer_hk'
) }}

with source_data as (
    select
        md5(cast(c.customer_hk as varchar) || '-' || cast(o.order_hk as varchar)) as order_customer_hk,
        c.customer_hk,
        o.order_hk,
        current_timestamp() as load_ts,
        'link_order_customer' as record_source
    from {{ ref('hub_customer') }} c
    join {{ ref('hub_order') }} o
        on c.customer_id = o.order_id  -- join on original business key
)

select *
from source_data

{% if is_incremental() %}
  where order_customer_hk not in (select order_customer_hk from {{ this }})
{% endif %}
