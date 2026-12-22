# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Körinstruktioner
### L1

```analyze-log.sh``` är ett bashscript som läser och plockar ut rader med statusen "ERROR". 
Körs från projektroten ~/automation_course/dba-automation:

```
bash scripts/analyze-log.sh
``` 

Bashscriptet skapar filen reports/errors.txt samt dess mapp reports/ om denna inte redan finns. Textfilens innehåll kan bland annat analyseras med:

```
cat reports/database-errors.txt
wc -l reports/database-errors.txt
```
Cat listar error-raderna, wc -l listar antalet, här 5. 








Komplettera denna del med instruktioner för dina egna skript och playbooks under kursen.
Kör kommandon från projektets rotkatalog om inget annat anges.

Publicera aldrig autentiseringsuppgifter, känslig information eller verkliga personuppgifter.

## Log analysis

Run from the project root:
	
	bash scripts/analyze-demo.sh

The report is saved in reports/demo-errors.txt
