select
    CUSTOMER_ID as customer_id,
    CUSTOMER_UNIQUE_ID as customer_unique_id
from {{ source('raw', 'customers') }}