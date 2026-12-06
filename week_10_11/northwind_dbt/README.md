# Northwind ELT pomocou dbt

Projekt používa PostgreSQL, tri vrstvy Bronze, Silver a Gold a samostatnú reportingovú schému. Zdroj orders.csv je kurzový súbor. Zvyšných sedem CSV je export z Northwind SQL skriptu v repozitári Dzoudzou13/Databazove_technologie:

- [Northwind zdrojový SQL](https://github.com/Dzoudzou13/Databazove_technologie/blob/7c280cec45fc4fbf6222336e5915258ea94da92c/week_6/Northwind/northwind.sql)
- [Predloha snehovej vločky](https://github.com/Dzoudzou13/Databazove_technologie/blob/7c280cec45fc4fbf6222336e5915258ea94da92c/week_7/Northwind%20/Northwind2.png)

Všetkých 196 objednávok z dodaného CSV sa zhoduje so zdrojovým SQL. Faktová tabuľka má jeden riadok na položku objednávky (518 riadkov) a používa order_detail_id ako kľúč. Hlavičkové prehľady preto počítajú unikátne order_id. Dimenzie zákazníka, produktu, dátumu a času sú rozdelené na poddimenzie podľa predlohy. Hodnota catalog_value je množstvo krát katalógová cena, keďže historická cena položky v zdroji chýba. Čas objednania je v CSV vždy polnoc.

## Spustenie

Z koreňa tohto priečinka spusti v PowerShelli nasledujúce príkazy. Prvý vykonaj iba pri prvej inštalácii. Druhý prepíše vstupné dáta v ôsmich tabuľkách schémy bronze.

    psql -U postgres -d postgres -f ingestion/00_create_database.sql
    psql -U postgres -d northwind_dbt -f ingestion/01_load_bronze.sql

Použi dbt Core s adaptérom dbt-postgres. Vytvor lokálny profiles.yml z profiles.example.yml a uprav nastavenia pripojenia. Potom spusti:

    $env:NORTHWIND_DB_PASSWORD = Read-Host "Heslo PostgreSQL" -MaskInput
    dbt debug --profiles-dir .
    dbt build --profiles-dir .

Pri virtuálnom prostredí použi priamu cestu k dbt.exe. Zdrojové CSV sa načítavajú z ingestion/data/. Pri lokálnom overení prešlo 28 modelov a 99 testov.

## Odovzdanie

Nahraj celý ZIP a tri PNG z priečinka reporty/. Dotazy na spustenie v pgAdmin sú v reporty/dotazy.sql a popisy sú v reporty/interpretacia.md. Priložené grafy boli vykreslené mimo pgAdminu z výsledkov týchto dotazov. Rozbalený projekt patrí do vetvy week-10. Lokálny profiles.yml, .venv, logs a target sú v .gitignore.
