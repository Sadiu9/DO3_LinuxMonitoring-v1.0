#!/bin/bash
# 1 — white, 2 — red, 3 — green, 4 — blue, 5 – purple, 6 — black

if [ -n "$1" ]
then
bgc_name=$1
else
echo "Недостаточно параметров"
exit 1
fi
if [ -n "$2" ]
then
colour_name=$2
else
echo "Недостаточно параметров"
exit 1
fi
if [ -n "$3" ]
then
bgc_value=$3
else
echo "Недостаточно параметров"
exit 1
fi
if [ -n "$4" ]
then
colour_value=$4
else
echo "Недостаточно параметров"
exit 1
fi

if [ $1 -eq $2 ] 
then
echo "Цвета шрифта и фона одного столбца не должны совпадать."
exit 1
elif [ $3 -eq $4 ]
then
echo "Цвета шрифта и фона одного столбца не должны совпадать."
exit 1
fi

bgc_name=$1
colour_name=$2
bgc_value=$3
colour_value=$4

dc="\e[0m"
case "$1" in
    "1")
        bgc_name="47m"
    ;;
    "2")
        bgc_name="41m"
    ;;
    "3")
        bgc_name="42m"
    ;;
    "4")
        bgc_name="44m"
    ;;
    "5")
        bgc_name="45m"
    ;;
    "6")
        bgc_name="46m"
    ;;
    *)
        echo "Неверный цвет"
        exit 1
    ;;
esac

case "$2" in
    "1")
        colour_name="\e[37;"
    ;;
    "2")
        colour_name="\e[31;"
    ;;
    "3")
        colour_name="\e[32;"
    ;;
    "4")
        colour_name="\e[34;"
    ;;
    "5")
        colour_name="\e[35;"
    ;;
    "6")
        colour_name="\e[36;"
    ;;
    *)
        echo "Неверный цвет"
        exit 1
    ;;
esac

case "$3" in
    "1")
        bgc_value="47m"
    ;;
    "2")
        bgc_value="41m"
    ;;
    "3")
        bgc_value="42m"
    ;;
    "4")
        bgc_value="44m"
    ;;
    "5")
        bgc_value="45m"
    ;;
    "6")
        bgc_value="46m"
    ;;
    *)
        echo "Неверный цвет"
        exit 1
    ;;
esac

case "$4" in
    "1")
        colour_value="\e[37;"
    ;;
    "2")
        colour_value="\e[31;"
    ;;
    "3")
        colour_value="\e[32;"
    ;;
    "4")
        colour_value="\e[34;"
    ;;
    "5")
        colour_value="\e[35;"
    ;;
    "6")
        colour_value="\e[36;"
    ;;
    *)
        echo "Неверный цвет"
        exit 1
    ;;
esac

HOSTNAME="${colour_name}${bgc_name}HOSTNAME${dc} = ${colour_value}${bgc_value}$(hostname)${dc}"

timezone=$(timedatectl show --property=Timezone --value)" "$(timedatectl show | grep RTCTimeUSec | awk '{print $4}')
TIMEZONE="${colour_name}${bgc_name}TIMEZONE${dc} = ${colour_value}${bgc_value}${timezone}${dc}"

USER="${colour_name}${bgc_name}USER$dc = ${colour_value}${bgc_value}$(whoami)$dc"

OS="${colour_name}${bgc_name}OS$dc = $colour_value$bgc_value$(cat /etc/os-release | grep PRETTY_NAME | awk -F '=' '{print $2}')$dc"

time=$(date | awk '{print $3}')" "$(date | awk '{print $2}')" "$(date | awk '{print $6}')" "$(date | awk '{print $4}')
DATE="${colour_name}${bgc_name}DATE$dc = $colour_value$bgc_value$time$dc"

UPTIME="${colour_name}${bgc_name}UPTIME$dc = $colour_value$bgc_value$(uptime -p)$dc"

UPTIME_SEC="${colour_name}${bgc_name}UPTIME_SEC$dc = $colour_value$bgc_value$(cat /proc/uptime | awk '{print $1}')$dc"

IP="${colour_name}${bgc_name}IP$dc = $colour_value$bgc_value$(ip -4 a show enp0s3 | grep inet | awk '{print $2}')$dc"

MASK="${colour_name}${bgc_name}MASK$dc = $colour_value$bgc_value$(ifconfig enp0s3 | grep mask | awk '{print $4}')$dc"

GATEWAY="${colour_name}${bgc_name}GATEWAY$dc = $colour_value$bgc_value$(ip -4 r | grep default)$dc"

ram_in_mb=$(LC_ALL=C free -m | grep Mem: | awk '{print $2}')
ram_total=$(echo "scale = 3; $ram_in_mb/1024" | bc -l)
RAM_TOTAL="${colour_name}${bgc_name}RAM_TOTAL$dc = $colour_value$bgc_value$ram_total GB$dc"

ram_in_mb=$(LC_ALL=C free -m | grep Mem: | awk '{print $3}')
ram_used=$(echo "scale = 3; $ram_in_mb/1024" | bc -l)
RAM_USED="${colour_name}${bgc_name}RAM_USED$dc = $colour_value$bgc_value$ram_used GB$dc"

ram_in_mb=$(LC_ALL=C free -m | grep Mem: | awk '{print $4}')
ram_free=$(echo "scale = 3; $ram_in_mb/1024" | bc -l)
RAM_FREE="${colour_name}${bgc_name}RAM_FREE$dc = $colour_value$bgc_value$ram_free GB$dc"

space_root=$(df / | grep / | awk '{print $2}')
SPACE_ROOT="${colour_name}${bgc_name}SPACE_ROOT$dc = $colour_value$bgc_value$(echo "scale = 2; $space_root/1024" | bc -l) MB$dc";

space_root_used=$(df / | grep / | awk '{print $3}')
SPACE_ROOT_USED="${colour_name}${bgc_name}SPACE_ROOT_USED$dc = $colour_value$bgc_value$(echo "scale = 2; $space_root_used/1024" | bc -l) MB$dc";

space_root_free=$(df / | grep / | awk '{print $4}')
SPACE_ROOT_FREE="${colour_name}${bgc_name}SPACE_ROOT_FREE$dc = $colour_value$bgc_value$(echo "scale = 2; $space_root_free/1024" | bc -l) MB$dc";

echo -e $HOSTNAME
echo -e $TIMEZONE
echo -e $USER
echo -e $OS
echo -e $DATE
echo -e $UPTIME
echo -e $IP
echo -e $MASK
echo -e $GATEWAY
echo -e $RAM_TOTAL
echo -e $RAM_USED
echo -e $RAM_FREE
echo -e $SPACE_ROOT
echo -e $SPACE_ROOT_USED
echo -e $SPACE_ROOT_FREE
