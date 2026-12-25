#!/usr/bin/env bash

#Skapar rapportmapp, om sådan inte finns
mkdir -p reports

#Söker på error, skapar .txt fil i ovan mapp
grep -E '^[0-9-]+ [0-9:]+ ERROR ' logs/database.log > reports/errors.txt

