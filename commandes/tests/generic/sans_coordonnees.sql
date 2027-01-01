-- tests/generic/sans_coordonnees.sql
{% test sans_coordonnees(model, column_name) %}

select {{ column_name }}
from {{ model }}
where regexp_matches({{ column_name }}, '@|([0-9]{2}[ .-]?){5}')

{% endtest %}
