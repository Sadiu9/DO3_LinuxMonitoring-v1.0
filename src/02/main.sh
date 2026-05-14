#!/bin/bash
# && timedatectl show | grep RTCTimeUSec | awk '{print $4}'
HOSTNAME="HOSTNAME = $(hostname)"
timezone=$(timedatectl show --property=Timezone --value)" "$(timedatectl show | grep RTCTimeUSec | awk '{print $4}')
TIMEZONE="TIMEZONE = $timezone"
USER="USER = $(whoami)"
OS="OS = $(cat /etc/os-release | grep PRETTY_NAME | awk -F '=' '{print $2}')"
time=$(date | awk '{print $3}')" "$(date | awk '{print $2}')" "$(date | awk '{print $6}')" "$(date | awk '{print $4}')
DATE="DATE = $time"
UPTIME="UPTIME = $(uptime -p)"
UPTIME_SEC="UPTIME_SEC = $(cat /proc/uptime | awk '{print $1}')"
IP="IP = $(ip -4 a show wlp1s0 | grep inet | awk '{print $2}')"
MASK="MASK = $(ifconfig wlp1s0 | grep mask | awk '{print $4}')"
GATEWAY="GATEWAY = $(ip -4 r | grep default)"
ram_in_mb=$(LC_ALL=C free -m | grep Mem: | awk '{print $2}')
ram_total=$(echo "scale = 3; $ram_in_mb/1024" | bc -l)
RAM_TOTAL="RAM_TOTAL = $ram_total"
ram_in_mb=$(LC_ALL=C free -m | grep Mem: | awk '{print $3}')
ram_used=$(echo "scale = 3; $ram_in_mb/1024" | bc -l)
RAM_USED="RAM_USED = $ram_used GB"
ram_in_mb=$(LC_ALL=C free -m | grep Mem: | awk '{print $4}')
ram_free=$(echo "scale = 3; $ram_in_mb/1024" | bc -l)
RAM_FREE="RAM_FREE = $ram_free GB"
space_root=$(df / | grep / | awk '{print $2}')
SPACE_ROOT="SPACE_ROOT = $(echo "scale = 2; $space_root/1024" | bc -l) MB";
space_root_used=$(df / | grep / | awk '{print $3}')
SPACE_ROOT_USED="SPACE_ROOT_USED = $(echo "scale = 2; $space_root_used/1024" | bc -l) MB";
space_root_free=$(df / | grep / | awk '{print $4}')
SPACE_ROOT_FREE="SPACE_ROOT_FREE = $(echo "scale = 2; $space_root_free/1024" | bc -l) MB";

echo $HOSTNAME 
echo $TIMEZONE
echo $USER
echo $OS
echo $DATE
echo $UPTIME
echo $IP
echo $MASK
echo $GATEWAY
echo $RAM_TOTAL
echo $RAM_USED
echo $RAM_FREE
echo $SPACE_ROOT
echo $SPACE_ROOT_USED
echo $SPACE_ROOT_FREE

echo "Write in file? Y/N"
read ask
if [[ $ask == "Y" || $ask == "y" ]]; then

    filename=$(date +%d_%m_%g_%H_%M_%S).status
    touch $filename
    echo $HOSTNAME >> $filename
    echo $TIMEZONE >> $filename
    echo $USER >> $filename
    echo $OS >> $filename
    echo $DATE >> $filename
    echo $UPTIME >> $filename
    echo $IP >> $filename
    echo $MASK >> $filename
    echo $GATEWAY >> $filename
    echo $RAM_TOTAL >> $filename
    echo $RAM_USED >> $filename
    echo $RAM_FREE >> $filename
    echo $SPACE_ROOT >> $filename
    echo $SPACE_ROOT_USED >> $filename
    echo $SPACE_ROOT_FREE >> $filename
fi
