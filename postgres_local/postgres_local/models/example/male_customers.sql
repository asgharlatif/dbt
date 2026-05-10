SELECT 
    customer_id, gender, annual_income,profession
FROM    
    --customers    
    {{ source('customers_raw', 'customers') }}
where 
    lower(gender)='male'
order by 
    annual_income desc
limit 
    10

