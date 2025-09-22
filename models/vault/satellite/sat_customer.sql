-- models/vault/sat_customer.sql
select
    md5(cast(customer_id as varchar)) as customer_hk,
    name,
    address,
    nation_id,
    phone,
    account_balance,
    market_segment,
   -- comment,
    current_timestamp() as load_ts,
    'stg_customer'      as record_source
from {{ ref('stg_customer') }}
