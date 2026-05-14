#!/bin/bash

if [ -n "$1" ]
then
directory=$1
else
echo "Недостаточно параметров"
exit 1
fi

param=$1
last_char=${param: -1}
if [ "$last_char" != "/" ]
then
echo "Неверная директория"
exit 1
fi

sec1=$(date +%s)

echo "Total number of folders (including all nested ones) = $(find $directory -type d 2> /dev/null| wc -l)"
echo "TOP 5 folders of maximum size arranged in descending order (path and size):"

tmp=1
du -ah $directory 2> /dev/null| sort -rh 2> /dev/null| head -n 5 | while read -r line
do
echo "$tmp - $(echo "$line" | awk '{print $2}')/, $(echo "$line" | awk '{print $1}')"
tmp=$(($tmp+1))
done

# ls /home/sadiu9 -R
echo "Total number of files = $(find $directory -type f 2> /dev/null | wc -l)"
echo "Number of:"
echo "Configuration files (with the .conf extension) = $(find  $directory -type f -name *.conf 2>/dev/null | wc -l)"
echo "Text files = $(find $directory -type f -name *.txt 2> /dev/null | wc -l)"
echo "Executable files = $(find $directory -type f -executable 2> /dev/null | wc -l)"
echo "Log files (with the extension .log) = $(find $directory -type f -name "*.log" 2> /dev/null| wc -l)"
echo "Archive files = $(find $directory -type f \( -name "*.zip" -o -name "*.tar*" -o -name "*.gz" -o -name "*.7z" -o -name "*.rar" \) 2> /dev/null| wc -l)" 
echo "Symbolic links = $(find $directory -type l 2> /dev/null| wc -l)"
echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"

tmp=1
find $directory -type f -exec du -h {} + 2> /dev/null | sort -rh 2> /dev/null | head -n 10| while read -r line
do
size=$(echo "$line" | awk '{print $1}')

path=$(echo "$line" | awk '{print $2}')
type=$(echo "$line" | awk -F "." '{print $NF}')

echo "$tmp - $path, $size, $type"
tmp=$((tmp+1))
done

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
tmp=1
find $directory -type f -exec du -h {} + 2> /dev/null | sort -rh 2> /dev/null | head -n 10| while read -r line
do
size=$(echo "$line" | awk '{print $1}')

path=$(echo "$line" | awk '{print $2}')
md5=$(md5sum "$path" | awk '{print $1}')

echo "$tmp - $path, $size, $md5"
tmp=$((tmp+1))
done

sec2=$(date +%s)
echo "Script execution time (in seconds) = $(($sec2 - $sec1))"
