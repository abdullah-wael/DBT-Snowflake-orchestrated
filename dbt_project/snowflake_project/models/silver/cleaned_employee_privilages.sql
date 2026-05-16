select 
EMPLOYEE_ID as employee_id,
PRIVILEGE_ID as privilege_id


from {{ ref('stg_employee_privileges') }}