-- models/marts/fct_commandes.sql
with commandes as (

    select * from {{ ref('int_commandes_dedoublonnees') }}

)

, fournisseurs as (

    select * from {{ ref('dim_fournisseurs_histo') }}

)

, jointure as (

    select commandes.id_commande
         , commandes.id_fournisseur
         , commandes.date_commande
         , commandes.date_livraison
         , commandes.quantite
         , fournisseurs.delai_promis_jours
         , commandes.date_livraison - commandes.date_commande as delai_reel_jours
    from commandes
    left join fournisseurs
        on commandes.id_fournisseur = fournisseurs.id_fournisseur
        and commandes.date_commande >= fournisseurs._valid_from
        and commandes.date_commande < fournisseurs._valid_to

)

, final as (

    select *
         , delai_reel_jours > delai_promis_jours as est_en_retard
    from jointure

)

select * from final
