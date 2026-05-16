select 
ID as order_id,
COALESCE((EMPLOYEE_ID), NULL) as employee_id,
COALESCE((CUSTOMER_ID), NULL) as customer_id,
CASE 
    WHEN ORDER_DATE > CURRENT_DATE()THEN NULL
    ELSE ORDER_DATE
END as order_date,
CASE 
    WHEN SHIPPED_DATE > CURRENT_DATE()THEN NULL
    ELSE SHIPPED_DATE
END as shipped_date,
COALESCE(SHIPPER_ID, NULL) as shipper_id,
COALESCE(TRIM(SHIP_NAME), 'UNKNOWN') as ship_name,
COALESCE(TRIM(SHIP_ADDRESS), 'UNKNOWN') as ship_address,
COALESCE(TRIM(SHIP_CITY), 'UNKNOWN') as ship_city,
COALESCE(TRIM(SHIP_STATE_PROVINCE), 'UNKNOWN') as ship_state_province,
COALESCE(TRIM(SHIP_ZIP_POSTAL_CODE), 'UNKNOWN') as ship_zip_postal_code,
COALESCE(TRIM(SHIP_COUNTRY_REGION), 'UNKNOWN') as ship_country_region,
COALESCE(SHIPPING_FEE, 0) as shipping_fee,
COALESCE(TAXES, 0) as taxes,
COALESCE(TRIM(PAYMENT_TYPE), 'UNKNOWN') as payment_type,
CASE 
    WHEN PAID_DATE > CURRENT_DATE() THEN NULL
    ELSE PAID_DATE
END as paid_date,
COALESCE(TRIM(NOTES), 'UNKNOWN') as notes,
COALESCE(TAX_RATE, 0) as tax_rate,
TAX_STATUS_ID as tax_status_id,
STATUS_ID AS order_status_id
from {{ ref('stg_orders') }}