-- models/staging/stg_fournisseurs.sql
select
    id_fournisseur
    , nom as nom_fournisseur
    , cast(delai_promis_jours as integer) as delai_promis_jours
from {{ source('raw', 'fournisseurs') }}
