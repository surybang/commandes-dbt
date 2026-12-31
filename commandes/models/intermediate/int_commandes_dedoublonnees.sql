-- models/intermediate/int_commandes_dedoublonnees.sql
select
    id_commande
    , id_fournisseur
    , date_commande
    , date_livraison
    , quantite
from {{ ref('stg_commandes') }}
qualify row_number() over (
    partition by id_commande
    order by date_livraison desc nulls last
) = 1
