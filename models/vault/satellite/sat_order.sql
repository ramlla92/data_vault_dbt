-- models/vault/sat_order.sql
select
    md5(cast(order_id as varchar)) as order_hk,
    order_status,
    total_price,
    order_date,
    order_priority,
    clerk,
    ship_priority,
    comment,
    current_timestamp() as load_ts,
    'stg_orders'        as record_source
from {{ ref('stg_orders') }}
