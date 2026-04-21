select
    ORDER_ID as order_id,
    PAYMENT_VALUE as payment_value
from {{ source('raw', 'payments') }}