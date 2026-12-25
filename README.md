# Automation och Skripting
#### Nike Törnros DBA26

## Del 1
### 1.1 Automatisering med Bash

Bash-skriptet scripts/analyze-log.sh läser logs/database.log, letar upp alla rader som innehåller "ERROR" och sparar denna data som en textfil i reports/errors.txt.

Scriptet körs från från projektets rotmapp med följande kommando:

```bash scripts/analyze-log.sh```

För att se vårt resultat:
```cat reports/errors.txt```
*Listar alla error-rader*

```wc -l reports/errors.txt```
*Skriver ut antalet error-rader, här 5*

![1.1_a](\inlämning\images\1.1_a)
