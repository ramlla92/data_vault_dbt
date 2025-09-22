-- models/vault/hub_supplier.sql
select
    md5(cast(supplier_id as varchar)) as supplier_hk,
    supplier_id                       as supplier_id,
    current_timestamp()               as load_ts,
    'stg_lineitem'                    as record_source
from (
    select distinct supplier_id
    from {{ ref('stg_lineitem') }}
)
