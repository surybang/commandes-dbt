-- tests/assert_aucune_version_perdue.sql
-- Pour chaque commande, la version gardée doit être la dernière reçue.
with recues as (

    select id_commande
         , max(_loaded_at) as _loaded_at
    from {{ ref('stg_commandes') }}
    group by id_commande

)

select recues.id_commande
     , recues._loaded_at as derniere_version_recue
     , gardees._loaded_at as version_gardee
from recues
left join {{ ref('int_commandes_dedoublonnees') }} as gardees
    on recues.id_commande = gardees.id_commande
where gardees._loaded_at is null
    or gardees._loaded_at < recues._loaded_at
