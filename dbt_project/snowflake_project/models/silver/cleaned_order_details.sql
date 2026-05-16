select 
ID as order_detail_id,
ORDER_ID as order_id,
PRODUCT_ID as product_id,
QUANTITY as quantity,
UNIT_PRICE as unit_price,
DISCOUNT as discount,
STATUS_ID as status_id,
CASE  WHEN 
DATE_ALLOCATED > CURRENT_DATE() THEN NULL
 ELSE DATE_ALLOCATED
  END as date_allocated,
PURCHASE_ORDER_ID as purchase_order_id,
INVENTORY_ID    as inventory_id
from {{ ref('stg_order_details') }}