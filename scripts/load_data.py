# scripts/load_data.py
import sys
from datetime import datetime
from pathlib import Path

import duckdb

URL = "https://minio.lab.sspcloud.fr/fabienhos/exemple_dbt"
BASE = Path(__file__).parents[1] / "commandes" / "commandes.duckdb"

mois = sys.argv[1]  # le mot écrit après le nom du script : septembre, octobre...
# La date à laquelle la liste des fournisseurs était vraie
DATES = {"septembre": "2026-09-01", "octobre": "2026-10-01", "novembre": "2026-11-01"}

connexion = duckdb.connect(BASE)
connexion.execute("CREATE SCHEMA IF NOT EXISTS raw")

# Les commandes : on ajoute les nouvelles lignes aux anciennes
connexion.execute("""
    CREATE TABLE IF NOT EXISTS raw.commandes (
        id_commande VARCHAR,
        id_fournisseur VARCHAR,
        date_commande VARCHAR,
        date_livraison VARCHAR,
        quantite VARCHAR,
        _loaded_at TIMESTAMP
    )
""")
connexion.execute(
    f"""
    INSERT INTO raw.commandes
    SELECT *, ?::TIMESTAMP
    FROM read_csv('{URL}/{mois}/commandes.csv', all_varchar = true)
    """,
    [datetime.now()],
)

# Les fournisseurs : on garde toutes les photos, chacune avec sa date
connexion.execute("""
    CREATE TABLE IF NOT EXISTS raw.fournisseurs (
        id_fournisseur VARCHAR,
        nom VARCHAR,
        delai_promis_jours VARCHAR,
        _as_of_date DATE,
        _loaded_at TIMESTAMP
    )
""")
connexion.execute(
    f"""
    INSERT INTO raw.fournisseurs
    SELECT *, DATE '{DATES[mois]}', ?::TIMESTAMP
    FROM read_csv('{URL}/{mois}/fournisseurs.csv', all_varchar = true)
    """,
    [datetime.now()],
)

connexion.close()
print(f"{mois} chargé")
