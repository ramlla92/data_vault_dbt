{{ config(materialized='table') }}

select
    -- Fact keys
    li.lineitem_hk,
    o.order_hk,
    c.customer_hk,
    p.part_hk,
    s.supplier_hk,

    -- Metrics
    li_sat.quantity,
    li_sat.extended_price,
    li_sat.discount,
    li_sat.tax,
    o_sat.total_price,

    -- Date key for dim_date
    md5(cast(o_sat.order_date as varchar)) as order_date_key

from {{ ref('hub_lineitem') }} li

-- Join lineitem satellite
join {{ ref('sat_lineitem') }} li_sat
    on li.lineitem_hk = md5(
        cast(li_sat.order_id as varchar) || '-' ||
        cast(li_sat.part_id as varchar) || '-' ||
        cast(li_sat.line_number as varchar)
    )

-- Join order hub + satellite
join {{ ref('hub_order') }} o
    on li.order_id = o.order_id
join {{ ref('sat_order') }} o_sat
    on li.order_id = o_sat.order_id

-- Join customer via link
join {{ ref('link_order_customer') }} loc
    on o.order_hk = loc.order_hk
join {{ ref('hub_customer') }} c
    on loc.customer_hk = c.customer_hk

-- Join part via link
join {{ ref('link_lineitem_part') }} lpl
    on li.line_number = lpl.line_number
    and li.part_id = lpl.part_id
join {{ ref('hub_part') }} p
    on lpl.part_id = p.part_id

-- Join supplier via link
join {{ ref('link_lineitem_supplier') }} lsl
    on li.line_number = lsl.line_number
    and li_sat.supplier_id = lsl.supplier_id
join {{ ref('hub_supplier') }} s
    on lsl.supplier_id = s.supplier_id
