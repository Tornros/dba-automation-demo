scripts/configure-demo.sh

#!/usr/bin/env bash
# Kör skriptet med bash.

config="${1:-config/database.conf}"
value="${2:-WARNING}"
# Första argumentet är konfigfilen, andra är loggnivån. Utan argument används standardvärdena.

# printf "%s\n" "$config"
# Bortkommenterad rad, den körs inte.

if [[ $value != INFO && $value != WARNING && $value != ERROR ]]; then
    echo "Invalid value: $value" >&2
    exit 1
fi
# Tillåter bara INFO, WARNING eller ERROR. Annars felmeddelande och avslut.


if [[ ! -f "config"||!-r"config" || ! -w "$config" ]]; then
        echo "Cannot read config" >&2
        exit 1
fi
# Kontrollerar att filen finns och går att läsa och skriva.

count=(grep-c'loglevel='"config")
status=$?
#grep -c = räknar rader
# count är antalet log_level-rader, status är grep-kommandots exitkod.

if [[ status-gt1||"count" != 1 ]]; then
        echo "Expected exactly 1 log_level entry" >&2
        exit 1
fi
# Avbryter om grep misslyckades eller om det inte finns exakt en log_level-rad.

if grep -Fxq "log_level=value""config"; then
        echo "Already configured, no change"
        exit 0

else
        status=$?
        if [[ $status -gt 1 ]]; then exit 1; fi
fi
# Har filen redan rätt värde görs ingenting. Avbryter om grep får ett fel.

tmp=(mktemp"{config}.XXXXXX") || exit 1
trap 'rm -f -- "$tmp"' EXIT
cp -p --

