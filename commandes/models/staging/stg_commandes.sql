-- models/staging/stg_commandes.sql
select cast(id_commande as integer) as id_commande
     , upper(trim(id_fournisseur)) as id_fournisseur
     , cast(date_commande as date) as date_commande
     , cast(date_livraison as date) as date_livraison
     , cast(quantite as integer) as quantite
     , _loaded_at
from {{ source('raw', 'commandes') }}
