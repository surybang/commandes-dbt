-- models/marts/dim_fournisseurs_histo.sql
select id_fournisseur
     , nom_fournisseur
     , delai_promis_jours
     , dbt_valid_from as _valid_from
     , coalesce(dbt_valid_to, cast('9999-12-31' as date)) as _valid_to
     , dbt_valid_to is null as _is_current
from {{ ref('snap_fournisseurs') }}