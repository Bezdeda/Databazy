# AmazonBooks dbt

PostgreSQL ELT so schémou STAR. Faktová tabuľka má jeden riadok na hodnotenie a tri dimenzie (kniha, používateľ, dátum). Zdroj ratings.csv nemá ratingId, preto ho pridelí import pomocou identity. ISBN je text. Súbor books.csv sa číta ako WIN1252. Pri duplicitnom ISBN staging uprednostní záznam s vyplnenými atribútmi a použije stabilné poradie.

Dimenzie zachytávajú aktuálny stav (SCD typu 1). Pri pravidelnom importe nových verzií používateľov by typ 2 umožnil analyzovať hodnotenia podľa vzdelania a povolania platného v čase hodnotenia. Zdrojový export historické verzie nemá.

## Spustenie

Z koreňa projektu vykonaj prvý príkaz len pri novej databáze. Druhý príkaz nahradí zdrojové dáta v piatich tabuľkách schémy bronze.

    psql -U postgres -d postgres -f ingestion/00_create_database.sql
    psql -U postgres -d amazonbooks_dbt -f ingestion/01_load_bronze.sql

Použi dbt Core s adaptérom dbt-postgres. Skopíruj profiles.example.yml ako profiles.yml a nastav pripojenie. V PowerShelli spusti:

    $env:AMAZONBOOKS_DB_PASSWORD = Read-Host "Heslo PostgreSQL" -MaskInput
    dbt debug --profiles-dir .
    dbt build --profiles-dir .

Podľa potreby použi priamu cestu k dbt.exe vo virtuálnom prostredí. Výsledné pohľady sú v schéme amazonbooks_reporting. SQL dotazy pre pgAdmin, dashboard a popis jednotlivých grafov sú v reporty/. Dashboard vychádza z dotazov spustených nad PostgreSQL a bol vykreslený mimo pgAdminu.
