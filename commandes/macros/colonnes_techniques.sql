-- macros/colonnes_techniques.sql
{% macro colonnes_techniques() %}
    cast(current_timestamp as timestamp) as _dbt_updated_at
         , '{{ invocation_id }}' as _dbt_run_id
{% endmacro %}