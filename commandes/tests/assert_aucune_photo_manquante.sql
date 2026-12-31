-- tests/assert_aucune_photo_manquante.sql
-- Les photos des fournisseurs doivent se suivre, un mois après l'autre.
with photos as (

    select distinct _as_of_date
    from {{ ref('stg_fournisseurs') }}

)

, ecarts as (

    select _as_of_date
         , lag(_as_of_date) over (order by _as_of_date) as _previous_date
    from photos

)

select _previous_date
     , _as_of_date
from ecarts
where _as_of_date > _previous_date + interval 1 month
