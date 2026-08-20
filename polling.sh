#!/bin/bash
# 功能：磁盘/CPU/内存检测、服务巡检、日志清理
# 定义日志文件
LOG_FILE=/var/log/auto_ops.log
DATE=$(date +"%Y-%m-%d %H:%M:%S")
echo "===== $DATE 运维巡检开始 =====" >> $LOG_FILE
# 1. 磁盘使用率检测
DISK_RATE=$(df -h / | awk 'NR==2{print $5}' | cut -d% -f1)
if [ $DISK_RATE -gt 85 ];then
    echo "【告警】根磁盘使用率过高：${DISK_RATE}%" >> $LOG_FILE
else
    echo "【正常】磁盘使用率：${DISK_RATE}%" >> $LOG_FILE
fi
# 2. 内存使用率检测
MEM_RATE=$(free | awk 'NR==2{print $3/$2*100}' | cut -d. -f1)
if [ $MEM_RATE -gt 90 ];then
    echo "【告警】内存使用率过高：${MEM_RATE}%" >> $LOG_FILE
else
    echo "【正常】内存使用率：${MEM_RATE}%" >> $LOG_FILE
fi
# 3. Nginx服务巡检、宕机重启
if ! systemctl status nginx >/dev/null 2>&1;then
    echo "【异常】Nginx已宕机，自动重启" >> $LOG_FILE
    systemctl start nginx
else
    echo "【正常】Nginx运行中" >> $LOG_FILE
fi
# 4. MySQL服务巡检、宕机重启
if ! systemctl status mysqld >/dev/null 2>&1;then
    echo "【异常】MySQL已宕机，自动重启" >> $LOG_FILE
    systemctl start mysqld
else
    echo "【正常】MySQL运行中" >> $LOG_FILE
fi
# 5. 自动清理7天前系统日志
find /var/log -name "*.log" -mtime +7 -delete
echo "【完成】过期日志清理成功" >> $LOG_FILE
echo "===== 本次巡检结束 =====" >> $LOG_FILE
echo ""
