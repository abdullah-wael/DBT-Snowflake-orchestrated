with purchase_orders as (
    select
        purchase_order_id,
        supplier_id,
        employee_id,
        purchase_order_status_id,
        submitted_date
    from {{ ref('cleaned_purchase_orders') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['purchase_order_detail_id']) }} as purchase_order_detail_key,
    p.product_key,
    s.supplier_key,
    e.employee_key,
    pos.purchase_order_status_key,
    d.DATE_DAY as date_key,
    pod.quantity,
    pod.unit_cost
from {{ ref('cleaned_purchase_order_details') }} pod
join purchase_orders po
    on po.purchase_order_id = pod.purchase_order_id
join {{ ref('dim_products') }} p
    on pod.product_id = p.product_id
join {{ ref('dim_supplier') }} s
    on po.supplier_id = s.supplier_id
join {{ ref('dim_employee') }} e
    on po.employee_id = e.employee_id
join {{ ref('dim_purchase_order_status') }} pos
    on po.purchase_order_status_id = pos.purchase_order_status_id
join {{ ref('dim_date') }} d
    on po.submitted_date = d.DATE_DAY