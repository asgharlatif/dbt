
-- Use the `ref` function to select from other models

select *
from {{ ref('my_first_dbt_model') }}
where id = 1
union all
select 223
{% if target.name == "prd" %}
union all
select 444
{% endif %}



