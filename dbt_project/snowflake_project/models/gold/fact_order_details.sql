with orders as (
    select
        order_id,
        shipper_id,
        customer_id,
        employee_id,
        order_date
    from {{ ref('cleaned_orders') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['order_detail_id']) }} as order_detail_key,
    p.product_key,          
    c.customer_key,         
    e.employee_key,          
    s.shipper_key,           
    d.DATE_DAY as order_date_key,              
    od.quantity,
    od.unit_price,
    od.discount
from {{ ref('cleaned_order_details') }} od
join orders o on od.order_id = o.order_id
join {{ ref('dim_products') }} p on od.product_id = p.product_id
join {{ ref('dim_customer') }} c on o.customer_id = c.customer_id
join {{ ref('dim_employee') }} e on o.employee_id = e.employee_id
left join {{ ref('dim_shipper') }} s on o.shipper_id = s.shipper_id
join {{ ref('dim_date') }} d on o.order_date = d.DATE_DAY
