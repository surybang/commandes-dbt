# scripts/create_secret.py
import secrets
from pathlib import Path

import duckdb

BASE = Path(__file__).parents[1] / "commandes" / "commandes.duckdb"

with duckdb.connect(BASE) as connexion:
    connexion.execute("CREATE SCHEMA IF NOT EXISTS coffre")
    connexion.execute("CREATE TABLE IF NOT EXISTS coffre.secret (valeur VARCHAR)")
    (existe,) = connexion.execute("SELECT count(*) FROM coffre.secret").fetchone()
    if existe:
        print("le secret existe déjà")
    else:
        connexion.execute("INSERT INTO coffre.secret VALUES (?)", [secrets.token_hex(32)])
        print("secret créé")
