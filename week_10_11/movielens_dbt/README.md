# MovieLens dbt – Week 10

## Vstupné dáta a PostgreSQL

Ak už máš naplnenú schému `bronze` v databáze `movielens_elt`, preskoč vytvorenie databázy aj import. Na novej inštalácii spusti z tohto priečinka:

```powershell
psql -U postgres -d postgres -f 00_create_database.sql
psql -U postgres -d movielens_elt -f load_bronze.sql
```

Loader číta sedem priložených CSV z priečinka `data`. Nespúšťaj ho opakovane nad už importovanými dátami, pridal by duplicitné riadky.

## Spustenie dbt

Vytvor lokálny `profiles.yml` z `profiles.example.yml` a uprav údaje pripojenia. Ak nemáš dbt, nainštaluj ho do vlastného Python prostredia cez `python -m pip install dbt-postgres`. V PowerShelli spusti:

```powershell
$env:MOVIELENS_DB_PASSWORD = Read-Host "Heslo PostgreSQL" -MaskInput
dbt debug --profiles-dir .
dbt build --profiles-dir .
```

Pri použití virtuálneho prostredia môžeš namiesto `dbt` zadať `.\.venv\Scripts\dbt.exe`.

Reporty sú v schéme `movielens_reporting`. Grafy a text na odovzdanie sú o úroveň vyššie.
