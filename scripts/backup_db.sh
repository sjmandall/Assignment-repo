#!/usr/bin/env bash
set -euo pipefail

DB_CONTAINER=${DB_CONTAINER:-"devops_db"}
BACKUP_DIR=${BACKUP_DIR:-"./backups"}
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${BACKUP_DIR}/devops_demo_${TIMESTAMP}.sql"

mkdir -p "${BACKUP_DIR}"

echo "Starting database backup from container ${DB_CONTAINER}..."

if ! docker ps --format '{{.Names}}' | grep -q "^${DB_CONTAINER}\$"; then
  echo "Error: container ${DB_CONTAINER} is not running."
  exit 1
fi

if docker exec "${DB_CONTAINER}" sh -c 'command -v mysqldump >/dev/null'; then
  docker exec "${DB_CONTAINER}" mysqldump -uroot -p"${MYSQL_ROOT_PASSWORD:-root_password}" devops_demo > "${BACKUP_FILE}"
  echo "Backup completed: ${BACKUP_FILE}"
  exit 0
else
  echo "Error: mysqldump not found inside container."
  exit 1
fi
