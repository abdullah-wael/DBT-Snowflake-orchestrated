select 
    ID as transaction_type_id,
    TRIM(TYPE_NAME) as transaction_type_name

from {{ ref('stg_inventory_transaction_types') }}