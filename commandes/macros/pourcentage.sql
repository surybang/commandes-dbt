-- macros/pourcentage.sql
{% macro pourcentage(numerateur, denominateur) %}
    round(100.0 * ({{ numerateur }}) / nullif({{ denominateur }}, 0), 1)
{% endmacro %}