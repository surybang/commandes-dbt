-- models/marts/achats/agg_reclamations_par_fournisseur.sql
with reclamations as (

    select * from {{ ref('stg_reclamations') }}

)

, commandes as (

    select * from {{ ref('fct_commandes') }}

)

, final as (

    select commandes.id_fournisseur
         , count(*) as nb_reclamations
         , count(distinct reclamations.cle_contact) as nb_contacts
    from reclamations
    inner join commandes
        on reclamations.id_commande = commandes.id_commande
    group by commandes.id_fournisseur

)

select * from final
