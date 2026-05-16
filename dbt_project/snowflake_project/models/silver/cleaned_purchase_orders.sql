select 
ID as purchase_order_id,
SUPPLIER_ID as supplier_id,
CREATED_BY as employee_id,
CASE 
    WHEN SUBMITTED_DATE > CURRENT_DATE() THEN NULL

    ELSE SUBMITTED_DATE
END as submitted_date,
CASE 
    WHEN CREATION_DATE > CURRENT_DATE() THEN NULL
    ELSE CREATION_DATE
END as creation_date,
STATUS_ID as purchase_order_status_id,
COALESCE(SHIPPING_FEE, 0) as shipping_fee,
COALESCE(TAXES, 0) as taxes,
CASE 
    WHEN PAYMENT_DATE > CURRENT_DATE() THEN NULL 
    ELSE PAYMENT_DATE 
END as payment_date,
PAYMENT_AMOUNT as payment_amount,
PAYMENT_METHOD as payment_method,
NOTES as notes,
APPROVED_BY as approved_by,
CASE 
    WHEN APPROVED_DATE > CURRENT_DATE() THEN NULL 
    ELSE APPROVED_DATE 
END as approved_date,
SUBMITTED_BY as submitted_by
from {{ ref('stg_purchase_orders') }}