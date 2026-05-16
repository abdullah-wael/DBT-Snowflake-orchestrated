select 
ID as invoice_id,
ORDER_ID as order_id,
CASE 
    WHEN INVOICE_DATE > CURRENT_DATE() THEN NULL 
    ELSE INVOICE_DATE 
END as invoice_date,
CASE 
    WHEN DUE_DATE > CURRENT_DATE() THEN NULL 
    ELSE DUE_DATE 
END as due_date,
COALESCE(TAX, 0) as tax,
COALESCE(SHIPPING, 0) as shipping,
COALESCE(AMOUNT_DUE, 0) as amount_due


from {{ref('stg_invoices')}}