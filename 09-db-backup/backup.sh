#!/bin/bash
PATH=/usr/local/bin:/usr/bin:/bin

BACKUP_DIR="/home/rocky/backup-project/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILE="$BACKUP_DIR/appdb_$TIMESTAMP.sql"

docker compose -f /home/rocky/db-project/docker-compose.yml exec -T db pg_dump -U devops appdb > "$FILE"

# Удаляем бэкапы старше 7 дней, чтобы не забить диск
find "$BACKUP_DIR" -type f -name "*.sql" -mtime +7 -delete
