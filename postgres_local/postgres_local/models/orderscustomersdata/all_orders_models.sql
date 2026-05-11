
with ctetable as 
(
    SELECT 
        order_id, customer_id, product_id, order_date, quantity, total_amount
    FROM    
        {{ source('customers_raw_1', 'tableorder') }}
    where 
        total_amount > 100
    order by 
        total_amount desc
    limit 
        10
),
final as (
    SELECT 
        order_id, customer_id, product_id, order_date, quantity, total_amount
    FROM    
        ctetable                
)

select * from final
