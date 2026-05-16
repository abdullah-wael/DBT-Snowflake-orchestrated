select 
{{dbt_utils.generate_surrogate_key(['transaction_type_id'])}} as transaction_type_key,
transaction_type_id,
transaction_type_name
from {{ ref('cleaned_inventory_transaction_types') }}