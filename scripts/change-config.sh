#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-WARNING}"
# Etablerar vilken fil som ska konfigureras samt vilket meddelande log_level ska ändras till: "WARNING"

if [[ $value != INFO && $value != WARNING && $value != ERROR ]]; then
	echo "Invalid value: $value" >&2
	exit 1
fi
# Om värdet != varken "INFO", "WARNING" eller "ERROR" avslutas scriptet ("exit 1") och felmeddelande visas. 

if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then
    echo "Cannot read config: $config" >&2
    exit 1
fi
# Kontrollerar att filen finns (-f), går att läsa (-r) samt att ändra (-w). Om inte, avsluta scriptet och visa felmeddelande. 

count=$(grep -c '^log_level=' "$config")
status=$?
# Räknar antal rader med inledningen "log_level=". $? är resultat från ovan paragraf.
# Scriptet avslutas åter igen om det misslyckas. 

if [[ $status -gt 1 || "$count" != 1 ]]; then
	echo "Expected exactly one log_level entry" >&2
	exit 1
fi
# Letar efter exakta raden vi vill ha. Finns den inte avslutas scriptet. 

if grep -Fxq "log_level=$value" "$config"; then
	echo "Already configured; no change"
	exit 0
else
	status=$?
	if [[ $status -gt 1 ]]; then exit 1; fi
fi
# Finns raden redan med rätt värde avslutas skriptet utan ändring. Finns raden inte, fortsätter scriptet, givet att grep inte fick ett fel.

mkdir -p backups || exit 1
cp -p -- "$config" backups/database-before.conf || exit 1
# Sparar en kopia av originalet innan vidare ändringar sker.

tmp=$(mktemp "${config}.XXXXXX") || exit 1
trap 'rm -f -- "$tmp"' EXIT
cp -p  -- "$config" "$tmp" || exit 1
sed "s/^log_level=.*/log_level=$value/" "$config" > "$tmp" || exit 1
mv -- "$tmp" "$config" || exit 1
echo "Updated log_level=$value"
# För säkerhetens skull skapar vi en tillfällig fil och ersätter sedan originalet. Trap tar bort tempfilen om något går fel.
