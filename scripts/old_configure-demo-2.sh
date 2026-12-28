#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-WARNING}"

# printf "%s\n" "$config"

if [[ $value != INFO && $value != WARNING && $value != ERROR ]]; then
    echo "Invalid value: $value" >&2
    exit 1
fi


if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then
	echo "Cannot read config" >&2
	exit 1
fi

count=$(grep -c '^log_level=' "$config")
status=$?
#grep -c = räknar rader

if [[ $status -gt 1 || "$count" != 1 ]]; then
	echo "Expected exactly 1 log_level entry" >&2
	exit 1
fi

if grep -Fxq "log_level=$value" "$config"; then
	echo "Already configured, no change"
	exit 0

else
	status=$?
	if [[ $status -gt 1 ]]; then exit 1; fi
fi

tmp=$(mktemp "${config}.XXXXXX") || exit 1
trap 'rm -f -- "$tmp"' EXIT
cp -p -- "$config" "$tmp" || exit 1
sed "s/^log_level=.*/log_level=$value/" "$config" > "$tmp" || exit 1
mv -- "$tmp" "$config" || exit 1
echo "Updated log_level=$value"

