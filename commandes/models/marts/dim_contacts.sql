-- models/marts/dim_contacts.sql
select cle_contact
     , id_contact
     , nom_contact
     , email_contact
from {{ ref('stg_reclamations') }}
qualify row_number() over (
    partition by cle_contact
    order by date_reclamation desc, id_reclamation desc
) = 1
