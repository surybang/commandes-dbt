-- checks/modeles_documentes.sql
select name
from {{ info_schema('models') }}
where description = ''