-- models/vault/hub_nation.sql
select
    md5(cast(nation_id as varchar)) as nation_hk,  -- surrogate hash key
    nation_id                                  as nation_id,
    current_timestamp()                         as load_ts,
    'stg_nation'                                as record_source
from {{ ref('stg_nation') }}
