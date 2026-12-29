#!/bin/sh
# port: 默认 18010,可用第一个入参覆盖(仅接受纯数字端口)
port=18010
if [ -n "$1" ] && [ "$1" -eq "$1" ] 2>/dev/null; then
    port="$1"
fi

sudo mkdir /home/temp
sudo chmod 777 /home/temp
sudo wget –no-check-certificate -O /home/temp/shadows https://raw.githubusercontent.com/haolie/yimer/master/shadows
sudo chmod +x /home/temp/shadows
sudo ufw allow $port/tcp 
sudo firewall-cmd --reload
sudo /home/temp/shadows -s "ss://AES-256-GCM:haolie@:$port" -verbose
