select 
{{dbt_utils.generate_surrogate_key(['order_status_id'])}} as order_status_key,
order_status_id,
order_status_name
from {{ ref('cleaned_order_status') }}