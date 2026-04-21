select
    ORDER_ID as order_id,
    CUSTOMER_ID as customer_id,
    CAST(ORDER_PURCHASE_TIMESTAMP as date) as order_date,
    LOWER(ORDER_STATUS) as order_status
from {{ source('raw', 'orders') }}