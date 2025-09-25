{{ config(materialized='table') }}

select
    distinct
    order_date as date_key,
    order_date as full_date,
    extract(year from order_date) as year,
    extract(quarter from order_date) as quarter,
    extract(month from order_date) as month,
    extract(day from order_date) as day,
    dayofweek(order_date) as weekday,
    date_part(week, order_date) as week_of_year,
    current_timestamp() as load_ts
from {{ ref('sat_order') }}
