#!/usr/bin/env bash

#Skapa rapportmapp
mkdir -p reports

#Sök på error
grep -E '^[0-9-]+ [0-9:]+ ERROR ' logs/demo.log > reports/demo-errors.txt

