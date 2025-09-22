-- models/vault/hub_part.sql
select
    md5(cast(part_id as varchar))     as part_hk,
    part_id                           as part_id,
    current_timestamp()               as load_ts,
    'stg_part'                        as record_source
from {{ ref('stg_part') }}

