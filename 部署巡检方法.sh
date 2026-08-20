#给polling一个执行权   
chmod +x polling.sh
#开启计划任务
crontab -e
#其中输入下面一行使服务器每三十分钟执行一遍巡检任务
*/30 * * * * /root/polling.sh
