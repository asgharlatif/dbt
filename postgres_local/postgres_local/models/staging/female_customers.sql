
SELECT 
    customer_id, gender, annual_income,profession
FROM    
    {{ source('customers_raw', 'customers') }}
where 
    lower(gender)='female'
order by 
    annual_income desc
limit 
    10

