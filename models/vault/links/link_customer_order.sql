-- models/vault/link_customer_order.sql
select
    md5(cast(customer_id as varchar) || '-' || cast(order_id as varchar)) as cust_order_hk,
    md5(cast(customer_id as varchar)) as customer_hk,
    md5(cast(order_id as varchar))    as order_hk,
    current_timestamp()               as load_ts,
    'stg_orders'                      as record_source
from {{ ref('stg_orders') }}
