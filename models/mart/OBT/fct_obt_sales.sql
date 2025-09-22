with lineitem as (
    select * from {{ ref('stg_lineitem') }}
),
orders as (
    select * from {{ ref('stg_orders') }}
),
customer as (
    select 
        c.customer_id,
        c.name as customer_name,
        c.address as customer_address,
        c.phone as customer_phone,
        c.account_balance,
        c.market_segment,
        n.name as customer_nation,
        r.name as customer_region
    from {{ ref('stg_customer') }} c
    join {{ ref('stg_nation') }} n on c.nation_id = n.nation_id
    join {{ ref('stg_region') }} r on n.region_id = r.region_id
),
supplier as (
    select 
        s.supplier_id,
        s.name as supplier_name,
        n.name as supplier_nation,
        r.name as supplier_region
    from {{ ref('stg_supplier') }} s
    join {{ ref('stg_nation') }} n on s.nation_id = n.nation_id
    join {{ ref('stg_region') }} r on n.region_id = r.region_id
),
part as (
    select 
        p.part_id,
        p.name as part_name,
        p.manufacturer,
        p.brand,
        p.type as part_type,
        p.size as part_size,
        p.container as part_container,
        p.retail_price
    from {{ ref('stg_part') }} p
)

select
    l.order_id,
    l.line_number,
    o.order_date,
    o.order_priority,
    o.ship_priority,
    o.clerk,
    o.order_status,
    c.customer_id,
    c.customer_name,
    c.customer_address,
    c.customer_phone,
    c.account_balance,
    c.market_segment,
    c.customer_nation,
    c.customer_region,
    l.supplier_id,
    s.supplier_name,
    s.supplier_nation,
    s.supplier_region,
    l.part_id,
    p.part_name,
    p.manufacturer,
    p.brand,
    p.part_type,
    p.part_size,
    p.part_container,
    p.retail_price,
    l.quantity,
    l.extended_price,
    l.discount,
    l.tax,
    (l.extended_price * (1 - l.discount)) as net_revenue,
    (l.extended_price * (1 - l.discount) * (1 + l.tax)) as gross_revenue,
    l.return_flag,
    l.line_status,
    l.ship_date,
    l.commit_date,
    l.receipt_date,
    l.ship_instruct,
    l.ship_mode,
    l.comment as line_comment,
    current_timestamp() as load_ts
from lineitem l
join orders o on l.order_id = o.order_id
join customer c on o.customer_id = c.customer_id
join part p on l.part_id = p.part_id
left join supplier s on l.supplier_id = s.supplier_id
