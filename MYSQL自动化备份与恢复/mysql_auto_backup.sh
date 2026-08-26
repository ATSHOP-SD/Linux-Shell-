#!/bin/bash
# MySQL8全自动备份脚本
BAK_DIR="/data/mysql_backup"
DATE=$(date +%Y%m%d_%H%M%S)
mkdir -p $BAK_DIR

# 全量备份
mysqldump -uroot -pRoot@123456 --all-databases > $BAK_DIR/all_$DATE.sql

# 自动清理7天前备份
find $BAK_DIR -name "*.sql" -mtime +7 -delete

echo "MySQL备份完成：$BAK_DIR/all_$DATE.sql"