{{ config(materialized='table') }}

with hub as (
    select
        supplier_id
    from {{ ref('hub_supplier') }}
),

sat as (
    select
        supplier_id,
        name,
        address,
        nation_id,
        phone,
        account_balance,
        comment
    from {{ ref('sat_supplier') }}
)

select
    h.supplier_id,      -- business key for joins
    s.name,
    s.address,
    s.nation_id,
    s.phone,
    s.account_balance,
    s.comment
from hub h
left join sat s
    on h.supplier_id = s.supplier_id
