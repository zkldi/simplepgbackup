#!/bin/sh
set -eu

: "${DATABASES:?DATABASES must be set (Set it to a list of space separated postgres database names)}"
: "${BACKUP_DEST:?BACKUP_DEST must be set to an rclone destination prefix (e.g. b2:mybucket)}"

TIMESTAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

for db in ${DATABASES}; do
  echo "[${TIMESTAMP}] Backing up ${db}..."
  pg_dump --no-owner --no-acl "${db}" \
    | gzip \
    | rclone rcat "${BACKUP_DEST}/${db}/${TIMESTAMP}.sql.gz"
  echo "[${TIMESTAMP}] ${db} done."
done

echo "[${TIMESTAMP}] All backups complete."
