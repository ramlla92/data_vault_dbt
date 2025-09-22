-- models/vault/link_order_lineitem.sql
select
    md5(cast(order_id as varchar) || '-' || cast(line_number as varchar)) as order_lineitem_hk,
    md5(cast(order_id as varchar))  as order_hk,
    md5(cast(part_id as varchar))   as part_hk,
    md5(cast(supplier_id as varchar)) as supplier_hk,
    current_timestamp()               as load_ts,
    'stg_lineitem'                    as record_source
from {{ ref('stg_lineitem') }}
