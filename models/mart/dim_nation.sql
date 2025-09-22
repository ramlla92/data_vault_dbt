-- models/mart/dim_nation.sql
select
    h.nation_hk,
    h.nation_id,
    s.name,
    s.region_id
from {{ ref('hub_nation') }} h
join {{ ref('stg_nation') }} s
    on h.nation_id = s.nation_id
