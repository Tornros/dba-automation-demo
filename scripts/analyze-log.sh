#!/usr/bin/env bash

logfile="${1:-logs/database.log}"
# Loggfilen anges som ett argument, så att detta script kan användas för olika loggfiler utan att behöva ändra i koden. Om ingen annan fil definieras när scriptet körs hänvisas scriptet till "logs/database.log".  

stamp=$(date +%Y%m%d-%H%M%S)
# Jag vill prova om tidsstämplar fungerar i filnamn genom att lägga till denna som en variabel.

if [[ ! -f "$logfile" || ! -r "$logfile" ]]; then
	echo "Cannot read logfile: $logfile" >&2
	exit 1
fi
# Kontrollerar att loggfilen går att läsa. Om inte avslutas koden. 

mkdir -p reports
# Skapar rapportmapp, om sådan inte finns. Om mkdir misslyckas avslutas scriptet. 

grep -E '^[0-9-]+ [0-9:]+ ERROR ' "$logfile" > reports/$(basename "$logfile")_"$stamp"_errors.txt
# Söker på error, skapar .txt fil i ovan mapp. Vår variabel "$logfile" dyker återigen upp istället för en fast sökväg. 
# (basenname "$logfile") döper filen efter vilken logfil som har analyserats.
# "$stamp" ger filnamnet en tidsstämpel.

