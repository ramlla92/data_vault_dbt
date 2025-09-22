-- models/vault/hub_order.sql
select
    md5(cast(order_id as varchar))    as order_hk,
    order_id                          as order_id,
    current_timestamp()               as load_ts,
    'stg_orders'                      as record_source
from {{ ref('stg_orders') }}
