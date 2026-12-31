-- models/marts/performance_fournisseurs.sql
with commandes as (

    select * from {{ ref('fct_commandes') }}

)

, fournisseurs as (

    select * from {{ ref('dim_fournisseurs') }}

)

, final as (

    select
        fournisseurs.id_fournisseur
        , fournisseurs.nom_fournisseur
        , count(*) as nb_commandes
        , count(commandes.date_livraison) as nb_livrees
        , count_if(commandes.est_en_retard) as nb_retards
        , round(
            100.0 * count_if(commandes.est_en_retard)
            / nullif(count(commandes.date_livraison), 0), 1
        ) as taux_retard_pct
    from commandes
    inner join fournisseurs
        on commandes.id_fournisseur = fournisseurs.id_fournisseur
    group by fournisseurs.id_fournisseur, fournisseurs.nom_fournisseur

)

select * from final
