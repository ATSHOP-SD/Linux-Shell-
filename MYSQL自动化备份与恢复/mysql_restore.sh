#!/bin/bash
if [ $# -ne 1 ];then
    echo "用法： ./mysql_restore.sh 备份文件路径"
    exit 1
fi
mysql -uroot -pRoot@123456 < $1
echo "数据恢复成功！"