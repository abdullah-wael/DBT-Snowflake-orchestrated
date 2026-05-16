select 
ID as customer_id,
TRIM(COMPANY) as company_name,
TRIM(LAST_NAME) as last_name,
TRIM(FIRST_NAME) as first_name,
TRIM(JOB_TITLE) as job_title,
COALESCE(TRIM(BUSINESS_PHONE), 'Unknown') as business_phone,
COALESCE(TRIM(HOME_PHONE), 'Unknown') as home_phone,
COALESCE(TRIM(MOBILE_PHONE), 'Unknown') as mobile_phone,
COALESCE(TRIM(FAX_NUMBER), 'Unknown') as fax_number,
COALESCE(TRIM(ADDRESS), 'Unknown') as address,
COALESCE(TRIM(CITY), 'Unknown') as city,
COALESCE(TRIM(STATE_PROVINCE), 'Unknown') as state_province,
COALESCE(TRIM(ZIP_POSTAL_CODE), 'Unknown') as zip_postal_code,
COALESCE(TRIM(COUNTRY_REGION), 'Unknown') as country_region,
COALESCE(TRIM(WEB_PAGE), 'Unknown') as web_page,
COALESCE(TRIM(NOTES), 'Unknown') as notes,
COALESCE(TRIM(ATTACHMENTS), 'Unknown') as attachments


from {{ ref('stg_customers') }}