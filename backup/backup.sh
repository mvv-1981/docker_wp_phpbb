#!/bin/bash
DATE=$(date +%Y-%m-%d_%H-%M)
BACKUP_DIR="/backup/$DATE"
mkdir -p "$BACKUP_DIR"
docker exec docker_wp_phpbb-db-1 mysqldump -uroot -p"$MYSQL_PASS" wordpress_db > "$BACKUP_DIR/wordpress.sql"
docker exec docker_wp_phpbb-db-1 mysqldump -uroot -p"$MYSQL_PASS" morozovvv_phpb1 > "$BACKUP_DIR/phpbb.sql"
tar -czf "/backup/backup_$DATE.tar.gz" "$BACKUP_DIR"
rm -rf "$BACKUP_DIR"
rclone copy "/backup/backup_$DATE.tar.gz" "$GDRIVE_REMOTE"
curl -s -X POST https://api.telegram.org/bot$BOT_TOKEN/sendMessage -d chat_id=$CHAT_ID -d text="✅ Бэкап завершён: backup_$DATE.tar.gz"
