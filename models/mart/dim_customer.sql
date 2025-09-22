with sat as (
    select
        customer_hk,
        name,
        address,
        account_balance,
        load_ts
    from {{ ref('sat_customer') }}
),
ranked as (
    select *,
           row_number() over (partition by customer_hk order by load_ts desc) as rn
    from sat
)
select
    customer_hk,
    name,
    address,
    account_balance,
    load_ts,
    case when rn = 1 then true else false end as is_current
from ranked
