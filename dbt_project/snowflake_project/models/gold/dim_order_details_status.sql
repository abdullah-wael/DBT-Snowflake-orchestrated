select 
{{dbt_utils.generate_surrogate_key(['order_details_status_id'])}} as order_details_status_key,
order_details_status_id,
order_details_status_name
from {{ ref('cleaned_order_details_status') }}