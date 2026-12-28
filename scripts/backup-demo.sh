#!/usr/bin/env bash

mkdir -p backups || exit 1 #|| = or. Lyckas inte mappskapandet: exit. Kommandot avbryts.

stamp=$(date +%Y%m%d-%H%M%S) || exit 1 #För att hämta tidsslag och skapa timestamp. Versaler/ gemener spelar roll.

target="backups/snapshot-$stamp"
archive="$target/files.tar.gz"

mkdir "$target" || exit 1 #Målmapp för snapshots

if tar -czf "$archive" data config; then
        echo "Backup created in $archive at $stamp"
else
        echo "Backup failed: $target" >&2
       exit 1
fi
