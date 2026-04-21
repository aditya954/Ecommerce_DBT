with final_dedup as (
    select
        order_id,
        customer_unique_id as customer_id,
        order_date,
        revenue,
        row_number() over (
            partition by order_id 
            order by order_date
        ) as rn
    from {{ ref('int_orders_enriched') }}
)

select
    order_id,
    customer_id,
    order_date,
    revenue
from final_dedup
where rn = 1