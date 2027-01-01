-- models/staging/stg_reclamations.sql
with reclamations as (

    select * from {{ source('raw', 'reclamations') }}

)

, secret as (

    select valeur from {{ source('coffre', 'secret') }}

)

select cast(reclamations.id_reclamation as integer) as id_reclamation
     , cast(reclamations.id_commande as integer) as id_commande
     , cast(reclamations.date_reclamation as date) as date_reclamation
     , reclamations.motif
     , left(sha256(secret.valeur || reclamations.id_contact), 16) as cle_contact
     , reclamations.id_contact
     , reclamations.nom_contact
     , lower(trim(reclamations.email_contact)) as email_contact
     , reclamations._loaded_at
from reclamations
cross join secret
