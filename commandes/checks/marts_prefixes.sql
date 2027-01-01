-- checks/marts_prefixes.sql
select name
from {{ info_schema('models') }}
where original_file_path like 'models/marts/%'
    and not regexp_matches(name, '^(dim|fct|agg|obt)_')
