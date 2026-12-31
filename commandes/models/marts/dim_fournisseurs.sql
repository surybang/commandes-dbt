-- models/marts/dim_fournisseurs.sql
select
    id_fournisseur
    , nom_fournisseur
    , delai_promis_jours
from {{ ref('stg_fournisseurs') }}
