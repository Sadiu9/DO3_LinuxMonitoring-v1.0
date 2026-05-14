#!/bin/bash

if [ -n "$1" ]
then
directory=$1
else
echo "Недостаточно параметров"
exit 1
fi

sec1=$(date +%s)

echo "Total number of folders (including all nested ones) = $(find $directory -type d 2> /dev/null| wc -l)"
echo "TOP 5 folders of maximum size arranged in descending order (path and size):"

tmp=1
du -ah $directory | sort -rh 2> /dev/null| head -n 5 | while read -r line
do
echo "$tmp - $(echo "$line" | awk '{print $2}')/, $(echo "$line" | awk '{print $1}')"
tmp=$(($tmp+1))
done

# ls /home/sadiu9 -R
echo "Total number of files = $(find $directory -type f 2> /dev/null | wc -l)"
echo "Number of:"
echo "Configuration files (with the .conf extension) = $(ls -l $directory *.conf 2>/dev/null | wc -l)"
echo "Text files = $(ls -f $directory *.txt 2> /dev/null | wc -l)"
echo "Executable files = $(find $directory -maxdepth 1 -type f -executable | wc -l)"
echo "Log files (with the extension .log) = $(find $directory -maxdepth 1 -type f -name "*.log" | wc -l)"
echo "Archive files = $(find $directory -maxdepth 1 -type f \( -name "*.zip" -o -name "*.tar*" -o -name "*.gz" -o -name "*.7z" -o -name "*.rar" \) | wc -l)" 
echo "Symbolic links = $(find $directory -maxdepth 1 -type l | wc -l)"
echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"

tmp=1
find $directory -type f -exec du -h {} + | sort -rh 2> /dev/null | head -n 10| while read -r line
do
size=$(echo "$line" | awk '{print $1}')
# Извлекаем полный путь (всё после первого пробела, сохраняя пробелы внутри пути)
path=$(echo "$line" | cut -d' ' -f2-)
type=$(echo "$line" | cut -d' ' -f2- | awk -F "." '{print $2}')

echo "$tmp - $path, $size, $type"
tmp=$((tmp+1))
done

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
tmp=1
find $directory -type f -exec du -h {} + | sort -rh 2> /dev/null | head -n 10| while read -r line
do
size=$(echo "$line" | awk '{print $1}')
# Извлекаем полный путь (всё после первого пробела, сохраняя пробелы внутри пути)
path=$(echo "$line" | cut -d' ' -f2-)
md5=$(md5sum "$path" | awk '{print $1}')

echo "$tmp - $path, $size, $ьв5"
tmp=$((tmp+1))
done

sec2=$(date +%s)
echo "Script execution time (in seconds) = $(($sec2 - $sec1))"