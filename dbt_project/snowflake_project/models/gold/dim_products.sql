SELECT  
{{ dbt_utils.generate_surrogate_key(['product_id']) }} as product_key,
product_id,
product_code,
product_name,
standard_cost,
list_price,
reorder_level,
target_level,
quantity_per_unit,
discontinued,
minimum_reorder_quantity,
category
FROM {{ ref('cleaned_products') }}