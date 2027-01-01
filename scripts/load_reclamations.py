# scripts/load_reclamations.py
from datetime import datetime
from pathlib import Path

import duckdb

URL = "https://minio.lab.sspcloud.fr/fabienhos/exemple_dbt/reclamations/reclamations.csv"
BASE = Path(__file__).parents[1] / "commandes" / "commandes.duckdb"

with duckdb.connect(BASE) as connexion:
    connexion.execute("CREATE SCHEMA IF NOT EXISTS raw")
    connexion.execute(f"""
        CREATE OR REPLACE TABLE raw.reclamations AS
        SELECT *, TIMESTAMP '{datetime.now()}' AS _loaded_at
        FROM read_csv('{URL}', all_varchar = true)
    """)

print("réclamations chargées")
