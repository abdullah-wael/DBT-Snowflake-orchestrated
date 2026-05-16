select 
ID as order_tax_status_id,
TRIM(TAX_STATUS_NAME) as order_tax_status_name

from {{ ref('stg_orders_tax_status') }}