#!/bin/bash
PATH=/usr/local/bin:/usr/bin:/bin

BACKUP_DIR="/home/rocky/backup-project/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILE="$BACKUP_DIR/appdb_$TIMESTAMP.sql"

TMP_FILE=$(mktemp -- "$BACKUP_DIR/.appdb_XXXXXXXX.tmp") || exit 1
trap 'rm -f -- "$TMP_FILE"' EXIT

if ! docker compose -f /home/rocky/db-project/docker-compose.yml exec -T db pg_dump -U devops appdb > "$TMP_FILE"; then
    echo "Ошибка pg_dump: резервная копия не создана" >&2
    exit 1
fi

mv -- "$TMP_FILE" "$FILE" || exit 1

# Удаляем бэкапы старше 7 дней, чтобы не забить диск
find "$BACKUP_DIR" -type f -name "*.sql" -mtime +7 -delete
