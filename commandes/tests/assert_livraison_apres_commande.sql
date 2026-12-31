-- tests/assert_livraison_apres_commande.sql
-- Une livraison ne peut pas avoir lieu avant la commande.
{{ config(severity='warn') }}

select *
from {{ ref('fct_commandes') }}
where date_livraison < date_commande