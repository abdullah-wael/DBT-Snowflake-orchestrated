select 
ID as privilege_id,
TRIM(PRIVILEGE_NAME) as privilege_name


from {{ ref('stg_privileges') }}