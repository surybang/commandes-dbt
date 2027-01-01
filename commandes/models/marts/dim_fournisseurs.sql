-- models/marts/dim_fournisseurs.sql
select id_fournisseur
     , nom_fournisseur
     , delai_promis_jours
from {{ ref('dim_fournisseurs_histo') }}
qualify row_number() over (
    partition by id_fournisseur
    order by _valid_from desc
) = 1
