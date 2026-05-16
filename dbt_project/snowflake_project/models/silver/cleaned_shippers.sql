select 
ID as shipper_id,
COALESCE(COMPANY, 'Unknown') as company_name,
COALESCE(LAST_NAME, 'Unknown') as last_name,
COALESCE(FIRST_NAME, 'Unknown') as first_name,
COALESCE(ADDRESS, 'Unknown') as address,
COALESCE(CITY, 'Unknown') as city,
COALESCE(STATE_PROVINCE, 'Unknown') as state_province,
COALESCE(ZIP_POSTAL_CODE, 'Unknown') as zip_postal_code,
COALESCE(COUNTRY_REGION, 'Unknown') as country_region,
COALESCE(WEB_PAGE, 'Unknown') as web_page,
COALESCE(NOTES, 'Unknown') as notes,
COALESCE(ATTACHMENTS, 'Unknown') as attachments
from {{ ref('stg_shippers') }}