select 
ID as product_id,
SUPPLIER_IDS as supplier_id,
COALESCE(TRIM(PRODUCT_CODE), 'NO CODE') as product_code,
COALESCE(TRIM(PRODUCT_NAME), 'NO NAME') as product_name,
COALESCE((STANDARD_COST), 0.0) as standard_cost,
COALESCE((LIST_PRICE), 0.0) as list_price,
COALESCE((REORDER_LEVEL), 0) as reorder_level,
COALESCE((TARGET_LEVEL), 0) as target_level,
COALESCE(TRIM(QUANTITY_PER_UNIT), ' UNKNOWN') as quantity_per_unit,
COALESCE(TRIM(DISCONTINUED), 'NO') as discontinued,
COALESCE((MINIMUM_REORDER_QUANTITY), 0) as minimum_reorder_quantity,
COALESCE(TRIM(CATEGORY), 'NO CATEGORY') as category
from {{ ref('stg_products') }}
QUALIFY ROW_NUMBER() OVER (PARTITION BY ID ORDER BY ID) = 1