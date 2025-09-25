{{ config(materialized='table') }}

select
    h.customer_id,          -- business key for joins
    c.name,
    c.address,
    c.nation_id,
    c.phone,
    c.account_balance
from {{ ref('hub_customer') }} h
join {{ ref('sat_customer') }} c
    on h.customer_hk = c.customer_hk
