{% macro insert_audit(actionname) -%}
    INSERT INTO public.dbt_audits (audit_type, created_at) VALUES('{{ actionname }}', CURRENT_TIMESTAMP); 
    commit;
{%- endmacro %}