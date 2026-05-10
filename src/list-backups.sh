#!/bin/sh
set -eu

: "${BACKUP_DEST:?BACKUP_DEST must be set to a rclone destination prefix (e.g. b2:mybucket)}"

rclone lsf "${BACKUP_DEST}" --dirs-only
rclone lsf --recursive "${BACKUP_DEST}"
