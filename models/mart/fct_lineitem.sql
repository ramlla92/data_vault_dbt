{{ config(materialized='table') }}

select
    -- Business keys
    li_sat.order_id,
    li_sat.line_number,
    o_sat.customer_id,
    li_sat.part_id,
    li_sat.supplier_id,

    -- Metrics
    li_sat.quantity,
    li_sat.extended_price,
    li_sat.discount,
    li_sat.tax,
    o_sat.total_price,

    -- Date
    o_sat.order_date

from {{ ref('sat_lineitem') }} li_sat

-- Join order satellite for total_price, customer, and order_date
join {{ ref('sat_order') }} o_sat
    on li_sat.order_id = o_sat.order_id

-- Join customer dimension
join {{ ref('dim_customer') }} c_dim
    on o_sat.customer_id = c_dim.customer_id

-- Join part dimension
join {{ ref('dim_part') }} p_dim
    on li_sat.part_id = p_dim.part_id

-- Join supplier dimension
join {{ ref('dim_supplier') }} s_dim
    on li_sat.supplier_id = s_dim.supplier_id
