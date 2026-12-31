-- models/intermediate/int_commandes_dedoublonnees.sql
with commandes as (

    select * from {{ ref('stg_commandes') }}

)

, correspondance as (

    select * from {{ ref('correspondance_fournisseurs') }}

)

, dedoublonnees as (

    select *
    from commandes
    qualify row_number() over (
        partition by id_commande
        order by date_livraison desc nulls last
    ) = 1

)

, final as (

    select dedoublonnees.id_commande
         , coalesce(correspondance.id_fournisseur, dedoublonnees.id_fournisseur) as id_fournisseur
         , dedoublonnees.date_commande
         , dedoublonnees.date_livraison
         , dedoublonnees.quantite
    from dedoublonnees
    left join correspondance
        on dedoublonnees.id_fournisseur = correspondance.ancien_code

)

select * from final
