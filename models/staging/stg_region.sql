-- models/staging/stg_region.sql

select
    r_regionkey  as region_id,
    r_name       as name,
    current_timestamp() as load_ts
from {{ source('tpch', 'region') }}
