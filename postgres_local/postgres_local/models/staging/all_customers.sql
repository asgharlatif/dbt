SELECT 
   *
FROM    
    {{ source('customers_raw', 'customers') }}
where 
    age > 20


