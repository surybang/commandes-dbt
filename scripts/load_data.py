# load_data.py

from pathlib import Path

import duckdb

URL = "https://minio.lab.sspcloud.fr/fabienhos/exemple_dbt/septembre"
BASE = Path(__file__).parents[1] / "commandes" / "commandes.duckdb"

connexion = duckdb.connect(BASE)
connexion.execute("CREATE SCHEMA IF NOT EXISTS raw")

for table in ["commandes", "fournisseurs"]:
    connexion.execute(f"""
        CREATE OR REPLACE TABLE raw.{table} AS
        SELECT * FROM read_csv('{URL}/{table}.csv', all_varchar = true)
    """)
    print(f"raw.{table} chargée")

connexion.close()
