# Automation och Skripting
#### Nike Törnros DBA26

## Del 1
### 1.1 Automatisering med Bash
Bash-skriptet ```scripts/analyze-log.sh``` läser vår loggfil, sparar alla rader som innehåller "ERROR" samt sparar denna data som en .txt-fil i ```reports/```.

Scriptet körs från projektets rotmapp med följande kommando. Anges ingen specifik loggfil hänvisas koden automatiskt till "logs/database.log":

```bash scripts/analyze-log.sh```

För att se vårt resultat:

```cat reports/errors.txt```

*Listar alla error-rader*

```wc -l reports/errors.txt```

*Skriver ut antalet error-rader, här 5*

![1.1_a](images/1.1_a.png)

Vi kan även använda detta script för att analysera en annan fil. För att göra detta lägger vi till vilken loggfil som ska analyseras, till exempel:

```bash scripts/analyze-log.sh logs/demo.log```

Här får vi två träffar:

![1.1_b](images/1.1_b.png)

Anges ingen fil hänvisar koden till sin "reservfil" logs/database.log:

```logfile="${1:-logs/database.log}"```

För att särskilja mellan error.txt-filer har jag valt att lägga till både tidsstämpel och namn till dessa filer. Tidsstämpeln gjordes med en variabel:

```stamp=$(date +%Y%m%d-%H%M%S)```

Jag vill även särskilja rapportfilerna med namn, baserat på vilken fil som analyserats. Den tidigare definierade variabeln ```$logfile``` dyker upp igen, men här tog jag hjälp av Claude för att ta bort sökvägen och endast behålla filnamnet, genom *basename*: 

```$(basename "$logfile")_...```

Detta ger oss rapportfiler som ser ut som följande, döpta efter sitt namn samt tidsstämpel när analysen genomfördes:

![1.1_c](images/1.1_c.png)

### 1.2 Konfigurationsändring med Bash

Scriptet körs återigen från rotmappen. För att sätta log_level till vårt standardvärde "WARNING":

    ```bash scripts/change-config.sh``` 

Har scriptet fungerat som det ska blir log_level "WARNING" i ```config/database.conf``` och vi får följande meddelande:

![1.2_a](images/1.2_a.png)

Om inget värde ändras då det redan står "WARNING" får vi följande meddelande:

![1.2_c](images/1.2_c.png)

Vi kan även ändra "WARNING" till "INFO" eller "ERROR" genom att köra:

```bash 
bash cripts/change-config.sh config/database.conf <INFO/ERROR>
```

Till skillnad från vårt första bashkommando definierar vi här filens plats. I koden skriver vi ut "första platsens" och "andra platsens" värden som koden refererar till om ej annat anges. 

```bash
config="${1:-config/database.conf}"
value="${2:-WARNING}"
```

Skriver vi då endast ```bash scripts/change-config.sh INFO``` tolkas filnamnet som "INFO" och vi får följande fel:

![1.2_b](images/1.2_b.png)

### 1.5 AI-användning

Under projektets gång har jag i viss utsträckning använt mig av LLM-verktyged Claude, då detta, i min mening, förklarar och bryter ner kod på ett sätt som är enkelt att förstå. Jag har använd Claude för att förklara vad exakata komponenter av ett script gör, för att jag själv ska kunna implementera detta i den bashkod som skrivits för detta projekt. 
