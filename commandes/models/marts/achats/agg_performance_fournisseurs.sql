-- models/marts/achats/agg_performance_fournisseurs.sql
with commandes as (

    select * from {{ ref('fct_commandes') }}

)

, fournisseurs as (

    select * from {{ ref('dim_fournisseurs') }}

)

, final as (

    select fournisseurs.id_fournisseur
         , fournisseurs.nom_fournisseur
         , count(*) as nb_commandes
         , count(commandes.date_livraison) as nb_livrees
         , count_if(commandes.est_en_retard) as nb_retards
         , {{ pourcentage('count(commandes.date_livraison)', 'count(*)') }} as taux_livraison_pct
         , {{ pourcentage(
               'count_if(commandes.est_en_retard)', 'count(commandes.date_livraison)'
           ) }} as taux_retard_pct
    from commandes
    inner join fournisseurs
        on commandes.id_fournisseur = fournisseurs.id_fournisseur
    group by fournisseurs.id_fournisseur, fournisseurs.nom_fournisseur

)

select * from final
