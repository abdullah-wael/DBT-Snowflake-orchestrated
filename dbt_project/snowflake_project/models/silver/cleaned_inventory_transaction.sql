select
    ID as transaction_id,
    TRANSACTION_TYPE as transaction_type_id,
    CASE
        WHEN TRANSACTION_CREATED_DATE > CURRENT_DATE()
        THEN NULL
        ELSE TRANSACTION_CREATED_DATE
    END as transaction_created_date,
    CASE 
        WHEN TRANSACTION_MODIFIED_DATE > CURRENT_DATE() 
        THEN NULL 
        ELSE TRANSACTION_MODIFIED_DATE 
    END as transaction_modified_date,
    PRODUCT_ID as product_id,
    QUANTITY as quantity,
    PURCHASE_ORDER_ID as purchase_order_id,
    CUSTOMER_ORDER_ID as customer_order_id,
    coalesce(nullif(trim(COMMENTS), ''), 'no comments') as comments
from {{ ref('stg_inventory_transactions') }}