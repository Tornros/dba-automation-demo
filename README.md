# Automation och Skripting
#### Nike Törnros DBA26

## Del 1
### 1.1 Automatisering med Bash
Bash-skriptet ```scripts/analyze-log.sh``` läser vår loggfil, sparar alla rader som innehåller "ERROR" samt sparar denna data som en .txt-fil i ```reports/```.

Anges ingen specifik loggfil hänvisas koden till "standardfilen" ```logs/database.log``` genom scriptets första rad ```logfile="${1:-logs/database.log}"```.
Scriptet körs från projektets rotmapp med följande kommando:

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

#### Tidsstämpel och namn

För att hålla isär våra skapade rapportfiler vill jag särskilja rapportfilerna med namn, baserat på *vilken* fil som analyserats *när*. Unika namn undviker även problemet att gamla rapportfiler skrivs över. Tidsstämpeln gjordes med en variabel i början av skriptet:

```stamp=$(date +%Y%m%d-%H%M%S)```

Den tidigare definierade variabeln ```$logfile``` dyker upp igen, men här tog jag hjälp av Claude för att ta bort sökvägen och endast behålla filnamnet, genom *basename*: 

```$(basename "$logfile")_...```

Vårt slutgiltiga namn kommer alltså se ut som följande:

```... > reports/$(basename "$logfile")_"$stamp"_errors.txt```

Detta ger oss rapportfiler som ser ut som följande, döpta efter sitt namn samt tidsstämpel när analysen genomfördes:

![1.1_c](images/1.1_c.png)

### 1.2 Konfigurationsändring med Bash

```change_config.sh``` körs återigen från rotmappen. För att sätta log_level till vårt standardvärde "WARNING":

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

### 1.3 Konfigurationshantering med Ansible

```manager.yml```, vår Playbook, här finns våra tasks som ska utföras. Playbooken skapar (idempotent) mappen ```/archives```, ändrar loglevel till "WARNING" i filen ```/config/database.conf``` samt ändrar rättigheter. Kommandot körs från projektroten:

```ansible-playbook -i ansible/inventory.yml ansible/manager.yml```

Innan scriptet körs:

![1.3_a](images/1.3_a.png)

Efter scriptet körts har vår nya mapp skapats:

![1.3_b](images/1.3_b.png)
![1.3_c](images/1.3_c.png)

Även log_level har ändrats i ```/config/database.conf```:

![1.3_loglevel_1](images/1.3_loglevel_1.png)

Om log_level redan = WARNING och mappen ```/archives/``` redan finns när vi kör playbooken sker inga ändringar. ```/archives``` skapas inte igen och log_level ändras inte:

![1.3_unchanged](images/1.3_unchanged.png)

Vi kan även ändra log_level till något annat, till exempel "ISSUE":

```ansible-playbook -i ansible/inventory.yml ansible/manager.yml -e log_level=ISSUE```

![1.3_issue](images/1.3_issue.png)

#### Rättigheter
```config/database.conf```: 0750, ägaren får läsa, skriva och gå in. Gruppen får läsa och gå in. Övriga får inga rättigheter.

```reports/```: 0640, ägaren får läsa och skriva. Grupper får läsa. Övriga får inga rättigheter.

### 1.5 AI-användning

Under projektets gång har jag i viss utsträckning använt mig av LLM-verktyged Claude för att förklara och bryta ner kod på ett sätt som är enkelt att förstå. Jag har använd Claude för att förklara vad exakata komponenter av ett script gör, för att jag själv ska kunna implementera detta i den bashkod som skrivits för detta projekt. 
