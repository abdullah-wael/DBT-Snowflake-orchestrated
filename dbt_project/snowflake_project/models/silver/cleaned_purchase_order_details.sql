select 
ID as purchase_order_detail_id,
PURCHASE_ORDER_ID as purchase_order_id,
PRODUCT_ID as product_id,
QUANTITY as quantity,
UNIT_COST as unit_cost,
CASE 
    WHEN DATE_RECEIVED > CURRENT_DATE() THEN NULL 
    ELSE DATE_RECEIVED 
END as date_received,
 CASE 
    WHEN POSTED_TO_INVENTORY =  TRUE THEN 1
    WHEN POSTED_TO_INVENTORY =  FALSE THEN 0
    ELSE NULL 
END as posted_to_inventory,
INVENTORY_ID as inventory_id


from {{ ref('stg_purchase_order_details') }}