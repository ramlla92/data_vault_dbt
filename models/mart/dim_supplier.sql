{{ config(materialized='table') }}

with hub as (
    select
        supplier_hk,
        supplier_id
    from {{ ref('hub_supplier') }}
),

sat as (
    select
        supplier_sat_key,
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
    h.supplier_hk,
    s.supplier_id,
    s.name,
    s.address,
    s.nation_id,
    s.phone,
    s.account_balance,
    s.comment
from hub h
left join sat s
    on h.supplier_id = s.supplier_id
