#!/bin/bash
mkdir -p web mysql_data
docker-compose up -d
echo "LNMP容器环境启动完成！访问：http://本机IP"