-- models/staging/stg_part.sql
select
    p_partkey    as part_id,
    p_name       as name,
    p_mfgr       as manufacturer,
    p_brand      as brand,
    p_type       as type,
    p_size       as size,
    p_container  as container,
    p_retailprice as retail_price,
    p_comment    as comment,
    current_timestamp() as load_ts
from {{ source('tpch', 'part') }}
