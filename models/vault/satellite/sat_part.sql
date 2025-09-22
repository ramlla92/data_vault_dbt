-- models/vault/sat_part.sql
select
    md5(cast(part_id as varchar)) as part_hk,
    name,
    manufacturer,
    brand,
    type,
    size,
    container,
    retail_price,
    comment,
    current_timestamp() as load_ts,
    'stg_part'          as record_source
from {{ ref('stg_part') }}
