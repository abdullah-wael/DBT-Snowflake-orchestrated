select 
{{dbt_utils.generate_surrogate_key(['purchase_order_status_id'])}} as purchase_order_status_key,
purchase_order_status_id,
purchase_order_status_name
from {{ ref('cleaned_purchase_order_status') }}