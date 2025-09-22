select
    l.cust_order_hk as fact_order_id,
    h_customer.customer_id,
    h_order.order_id,
    s_order.total_price,      -- use existing column name
    s_order.order_date
from {{ ref('link_customer_order') }} l
join {{ ref('hub_customer') }} h_customer
    on l.customer_hk = h_customer.customer_hk
join {{ ref('hub_order') }} h_order
    on l.order_hk = h_order.order_hk
join {{ ref('sat_order') }} s_order
    on h_order.order_hk = s_order.order_hk
