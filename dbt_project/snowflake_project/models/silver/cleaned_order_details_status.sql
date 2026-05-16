select 
ID as order_details_status_id,
TRIM(STATUS) as order_details_status_name

from {{ ref('stg_order_details_status') }}