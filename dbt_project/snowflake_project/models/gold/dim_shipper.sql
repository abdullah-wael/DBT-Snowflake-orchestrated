select 
{{dbt_utils.generate_surrogate_key(['shipper_id'])}} as shipper_key,
shipper_id,
company_name,
last_name,
first_name,
address,
city,
state_province,
zip_postal_code,
country_region,
web_page,
notes,
attachments
from {{ ref('cleaned_shippers') }}
