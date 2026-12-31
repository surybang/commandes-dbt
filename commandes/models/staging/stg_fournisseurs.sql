-- models/staging/stg_fournisseurs.sql
select id_fournisseur
     , nom as nom_fournisseur
     , cast(delai_promis_jours as integer) as delai_promis_jours
     , _as_of_date
     , _loaded_at
from {{ source('raw', 'fournisseurs') }}
qualify row_number() over (
    partition by id_fournisseur, _as_of_date
    order by _loaded_at desc
) = 1
