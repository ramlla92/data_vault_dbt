-- models/staging/stg_nation.sql

select
    n_nationkey   as nation_id,
    n_name        as name,
    n_regionkey   as region_id,
    current_timestamp() as load_ts
from {{ source('tpch', 'nation') }}
