select
    order_id,
    customer_id,
    cast(order_purchase_timestamp as date) as order_date,
    lower(order_status) as order_status
from {{ source('raw', 'orders') }}