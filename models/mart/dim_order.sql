{{ config(
    materialized='table'
) }}

with hub as (
    select
        order_hk,
        order_id
    from {{ ref('hub_order') }}
),

sat as (
    select
        order_sat_key,
        order_id,
        customer_id,
        order_status,
        total_price,
        order_date,
        order_priority,
        clerk,
        ship_priority,
        comment
    from {{ ref('sat_order') }}
)

select
    h.order_hk,           -- from hub
    s.order_id,           -- business key
    s.customer_id,
    s.order_status,
    s.total_price,
    s.order_date,
    s.order_priority,
    s.clerk,
    s.ship_priority,
    s.comment
from hub h
left join sat s
    on h.order_id = s.order_id
