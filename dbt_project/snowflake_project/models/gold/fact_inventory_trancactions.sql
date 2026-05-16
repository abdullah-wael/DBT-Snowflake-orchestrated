select 
    {{ dbt_utils.generate_surrogate_key(['transaction_id']) }} as inventory_transaction_key,
    p.product_key,                    
    tt.transaction_type_key,          
    dc.DATE_DAY as created_date_key,  
    dm.DATE_DAY as modified_date_key, 
    it.quantity
from {{ ref('cleaned_inventory_transaction') }} it
join {{ ref('dim_products') }} p on it.product_id = p.product_id
join {{ ref('dim_inventory_transaction_types') }} tt on it.transaction_type_id = tt.transaction_type_id
left join {{ ref('dim_date') }} dc on it.transaction_created_date = dc.DATE_DAY
left  join {{ ref('dim_date') }} dm on it.transaction_modified_date = dm.DATE_DAY