SELECT 
    s.order_id, s.customer_id, s.product_id,p.product_name, s.order_date, s.quantity, s.total_amount
FROM    
    {{ source('customers_raw', 'tableorder') }} s

INNER JOIN 
    {{ ref('productfile') }} p
ON 
    s.product_id = p.product_id

where 
    s.quantity < {{ var('quantity_var') }}
