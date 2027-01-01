-- checks/donnees_personnelles_signalees.sql
select node_unique_id
     , column_name
from {{ info_schema('node_columns') }}
where regexp_matches(column_name, '_contact$|email|telephone')
    and not coalesce(list_contains(tags, 'donnee_personnelle'), false)
