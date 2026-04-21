with payments_agg as (
    select
        order_id,
        sum(payment_value) as total_payment
    from {{ ref('stg_payments') }}
    group by order_id
),

orders_dedup as (
    select
        order_id,
        customer_id,
        order_date,
        order_status,
        row_number() over (partition by order_id order by order_date) as rn
    from {{ ref('stg_orders') }}
)

select
    o.order_id,
    c.customer_unique_id,
    o.order_date,
    o.order_status,
    p.total_payment,

    case 
        when o.order_status = 'cancelled' then 0
        else p.total_payment
    end as revenue

from orders_dedup o
join {{ ref('stg_customers') }} c
    on o.customer_id = c.customer_id
join payments_agg p
    on o.order_id = p.order_id
where o.rn = 1