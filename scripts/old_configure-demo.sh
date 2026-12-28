#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-WARNING}

printf "%s\n" "$config"

if [[ ! -f "$config" || ! -r "$config" ]]; then

	echo "Cannot read config" >&2

	exit 1

fi

	mkdir -p backups || exit 1

	sed -i.bak 's/^log_level=.*/log_level=WARNING/' "$config" || exit 1
	mv "$config.bak" backups/database-before.conf || exit 1

	grep '^log_level=' "$config"

fi
