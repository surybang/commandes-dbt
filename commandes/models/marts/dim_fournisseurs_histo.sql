-- models/marts/dim_fournisseurs_histo.sql
with photos as (

    select * from {{ ref('stg_fournisseurs') }}

)

, comparees as (

    select id_fournisseur
         , nom_fournisseur
         , delai_promis_jours
         , _as_of_date
         , lag(_as_of_date) over (
               partition by id_fournisseur order by _as_of_date
           ) as _previous_date
         , lag(nom_fournisseur) over (
               partition by id_fournisseur order by _as_of_date
           ) as nom_precedent
         , lag(delai_promis_jours) over (
               partition by id_fournisseur order by _as_of_date
           ) as delai_precedent
    from photos

)

, changements as (

    select *
    from comparees
    where _previous_date is null
        or nom_fournisseur is distinct from nom_precedent
        or delai_promis_jours is distinct from delai_precedent

)

, final as (

    select id_fournisseur
         , nom_fournisseur
         , delai_promis_jours
         , _as_of_date as _valid_from
         , coalesce(
               lead(_as_of_date) over (partition by id_fournisseur order by _as_of_date)
               , cast('9999-12-31' as date)
           ) as _valid_to
         , lead(_as_of_date) over (
               partition by id_fournisseur order by _as_of_date
           ) is null as _is_current
    from changements

)

select * from final
