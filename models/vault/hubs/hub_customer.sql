-- models/vault/hub_customer.sql
select
    md5(cast(customer_id as varchar)) as customer_hk,
    customer_id                       as customer_id,
    current_timestamp()               as load_ts,
    'stg_customer'                    as record_source
from {{ ref('stg_customer') }}
