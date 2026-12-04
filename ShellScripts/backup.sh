#!/usr/bin/env bash
# Author: Codex, for the DeveloperPortfolio starter.
set -eu
umask 077
if [ "$#" -ne 1 ]; then
  echo 'Usage: ./backup.sh <folder>' >&2
  exit 2
fi
if [ ! -d "$1" ]; then
  printf 'Folder does not exist: %s\n' "$1" >&2
  exit 1
fi

source_dir=$(cd -- "$1" && pwd -P)
destination="$HOME/DeveloperPortfolio_Backups"
mkdir -p -- "$destination"
destination=$(cd -- "$destination" && pwd -P)
case "$destination/" in
  "${source_dir%/}/"*) echo 'Choose a source outside the backup destination and its parents.' >&2; exit 1 ;;
esac

stamp=$(date +%F_%H-%M-%S)
name="backup_$stamp.tar.gz"
temporary=$(mktemp "$destination/.pending.XXXXXXXX")
trap 'rm -f -- "$temporary"' EXIT
if tar -czf "$temporary" -C "$(dirname -- "$source_dir")" -- "$(basename -- "$source_dir")" &&
   ln -- "$temporary" "$destination/$name"; then
  size=$(du -h -- "$destination/$name" | cut -f1)
  printf '%s OK %s %s\n' "$stamp" "$name" "$size" >> "$destination/backup.log"
  printf 'Backup created: %s (%s)\n' "$name" "$size"
else
  printf '%s FAILED %s\n' "$stamp" "$name" >> "$destination/backup.log"
  echo 'Backup failed. Check disk space, permissions or a duplicate timestamp.' >&2
  exit 1
fi
