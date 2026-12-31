-- models/staging/stg_fournisseurs.sql
select id_fournisseur
     , nom as nom_fournisseur
     , cast(delai_promis_jours as integer) as delai_promis_jours
     , _as_of_date
from {{ source('raw', 'fournisseurs') }}
