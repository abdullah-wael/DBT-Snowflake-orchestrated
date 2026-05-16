select 
ID as purchase_order_status_id,
TRIM(STATUS) as purchase_order_status_name
from {{ ref('stg_purchase_order_status') }}