{{ config(materialized='table') }}

with hub as (
    select
        part_id
    from {{ ref('hub_part') }}
),

sat as (
    select
        part_id,
        name,
        manufacturer,
        brand,
        type,
        size,
        container,
        retail_price,
        comment
    from {{ ref('sat_part') }}
)

select
    h.part_id,          -- business key for joins
    s.name,
    s.manufacturer,
    s.brand,
    s.type,
    s.size,
    s.container,
    s.retail_price,
    s.comment
from hub h
left join sat s
    on h.part_id = s.part_id
