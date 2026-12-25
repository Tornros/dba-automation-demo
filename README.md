# Automation och Skripting
#### Nike Törnros DBA26

## Del 1
### 1.1 Automatisering med Bash

Bash-skriptet ```scripts/analyze-log.sh``` läser ```logs/database.log```, letar upp alla rader som innehåller "ERROR" och sparar denna data som en .txt-fil i ```reports/errors.txt```.

Scriptet körs från från projektets rotmapp med följande kommando:

```bash scripts/analyze-log.sh```

För att se vårt resultat:

```cat reports/errors.txt```

*Listar alla error-rader*

```wc -l reports/errors.txt```

*Skriver ut antalet error-rader, här 5*

![1.1_a](\inlämning\images\1.1_a.png)

### 1.2 Konfigurationsändring med Bash



Givet att allt fungerat som det ska, får vi följande meddelande när vi kört scriptet:

![1.2_a](\inlämning\images\1.1_a.png)

### 1.5 AI-användning

Under projektets gång har jag i viss utsträckning använt mig av LLM-verktyged Claude, då detta, i min mening, förklarar och bryter ner kod på ett sätt som är enkelt att förstå. Jag har använd Claude för att förklara vad exakata komponenter av ett script gör, för att jag själv ska kunna implementera detta i den bashkod som skrivits för detta projekt. 
