{{ config(
    materialized='incremental',
    unique_key='lineitem_sat_key'
) }}

with source_data as (
    select
        md5(
            cast(order_id as varchar) || '-' ||
            cast(part_id as varchar) || '-' ||
            cast(supplier_id as varchar) || '-' ||
            cast(line_number as varchar) || '-' ||
            cast(quantity as varchar) || '-' ||
            cast(extended_price as varchar) || '-' ||
            cast(discount as varchar) || '-' ||
            cast(tax as varchar) || '-' ||
            cast(return_flag as varchar) || '-' ||
            cast(line_status as varchar) || '-' ||
            cast(ship_date as varchar) || '-' ||
            cast(commit_date as varchar) || '-' ||
            cast(receipt_date as varchar) || '-' ||
            cast(ship_instruct as varchar) || '-' ||
            cast(ship_mode as varchar) || '-' ||
            cast(comment as varchar)
        ) as lineitem_sat_key,
        order_id,
        part_id,
        supplier_id,
        line_number,
        quantity,
        extended_price,
        discount,
        tax,
        return_flag,
        line_status,
        ship_date,
        commit_date,
        receipt_date,
        ship_instruct,
        ship_mode,
        comment,
        current_timestamp() as load_ts,
        'stg_lineitem' as record_source
    from {{ ref('stg_lineitem') }}
)

select *
from source_data

{% if is_incremental() %}
where lineitem_sat_key not in (select lineitem_sat_key from {{ this }})
{% endif %}
