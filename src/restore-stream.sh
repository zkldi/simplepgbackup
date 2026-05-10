#!/bin/sh
set -eu

: "${BACKUP_DEST:?BACKUP_DEST must be set to a rclone destination prefix (e.g. b2:mybucket)}"

db="$1"
obj="$2"
exec rclone cat "${BACKUP_DEST}/${obj}" | gunzip | psql "$db"
