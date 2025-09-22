-- models/stg/stg_supplier.sql
select
    S_SUPPKEY   as supplier_id,
    S_NAME      as name,
    S_ADDRESS   as address,
    S_NATIONKEY as nation_id,
    S_PHONE     as phone,
    S_ACCTBAL   as account_balance,
    S_COMMENT   as comment,
    current_timestamp() as load_ts
from {{ source('tpch', 'supplier') }}
