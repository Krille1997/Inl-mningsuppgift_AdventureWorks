# AdventureWorks – Individuell uppgift

## Om projektet

I detta projekt analyserar jag försäljningsdata från databasen AdventureWorks2025. Syftet är att undersöka hur försäljningen skiljer sig mellan produktkategorier, månader och regioner.

## Analyser och innehåll

I projektet har jag arbetat med:

- Kopplat ihop tabeller med hjälp av SQL.
- Undersökt vilka produktkategorier som har högst och lägst försäljning.
- Undersökt hur försäljningen varierar över tid.
- Jämfört försäljning och antal unika kunder mellan regioner.
- Skapat tabeller och diagram med Pandas och Matplotlib.
- Delat upp diagramkoden i en separat Python-klass.
- Kontrollerat att resultaten från analyserna stämmer överens.
- Förklarat hur index kan påverka databasens prestanda.
- Skapat en återanvändbar rapportfunktion för olika tidsperioder.
- Jämfört försäljningen mellan två tidsperioder.

## Projektstruktur

Projektet är uppdelat i följande mappar och filer:

- Figures innehåller sparade diagram.
- Notebook innehåller rapporten Report.ipynb.
- Query innehåller SQL-frågorna i query.sql.
- src innehåller Python-filen fig_functions.py som används för att skapa diagrammen.
- README.md beskriver projektet.
- requirements.txt innehåller biblioteken som behövs.

## Köra projektet

1. Ladda ner projektet från GitHub.
2. Starta SQL Server och återställ databasen AdventureWorks2025.
3. Installera ODBC Driver 18 for SQL Server (om det saknas).
4. Installera biblioteken med `pip install -r requirements.txt`.
5. Öppna Notebook/Report.ipynb.
6. Välj rätt Python-miljö.
7. Anpassa anslutningsuppgifterna efter din lokala SQL Server.
8. Tryck på "Run All" och ange ditt lösenord.

## Python-version

Projektet är gjort med Python 3.14.7.