select
ID as order_status_id,
TRIM(STATUS_NAME) as order_status_name
from {{ ref('stg_orders_status') }}