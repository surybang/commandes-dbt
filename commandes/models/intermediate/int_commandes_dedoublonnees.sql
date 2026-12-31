-- models/intermediate/int_commandes_dedoublonnees.sql
{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='id_commande'
) }}

with commandes as (

    select * from {{ ref('stg_commandes') }}
    {% if is_incremental() %}
    where _loaded_at > (select max(deja._loaded_at) from {{ this }} as deja)
    {% endif %}

)

, correspondance as (

    select * from {{ ref('correspondance_fournisseurs') }}

)

, dedoublonnees as (

    select *
    from commandes
    qualify row_number() over (
        partition by id_commande
        order by _loaded_at desc, date_livraison desc nulls last
    ) = 1

)

, final as (

    select dedoublonnees.id_commande
         , coalesce(correspondance.id_fournisseur, dedoublonnees.id_fournisseur) as id_fournisseur
         , dedoublonnees.date_commande
         , dedoublonnees.date_livraison
         , dedoublonnees.quantite
         , dedoublonnees._loaded_at
         , {{ colonnes_techniques() }}
    from dedoublonnees
    left join correspondance
        on dedoublonnees.id_fournisseur = correspondance.ancien_code

)

select * from final
