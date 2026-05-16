select  
id as supplier_id ,
TRIM(COMPANY) AS company,

TRIM(FIRST_NAME) AS first_name,
TRIM(LAST_NAME) AS last_name,
TRIM(JOB_TITLE) AS job_title
from {{ ref('stg_suppliers') }}