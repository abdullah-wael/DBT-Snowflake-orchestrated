select 
{{dbt_utils.generate_surrogate_key(['supplier_id'])}} as supplier_key,
supplier_id,
company,
first_name,
last_name,
job_title
from {{ ref('cleaned_supplier') }}