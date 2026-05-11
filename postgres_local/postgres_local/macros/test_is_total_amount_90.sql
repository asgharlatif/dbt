{% test test_is_total_amount_90(model, column_name) %}

with validation as (

    select
        {{ column_name }} as total_amount

    from {{ model }}

),

validation_errors as (

    select
        total_amount

    from validation
    
    where total_amount = 91

)

select *
from validation_errors

{% endtest %}