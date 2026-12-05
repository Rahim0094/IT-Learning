#!/bin/bash

cat /proc/cpuinfo > cpu_info.txt
cat /etc/os-release | grep '^NAME=' > os_info.txt
cat /etc/os-release | grep '^NAME=' | awk -F '"' '{print $2}' >> os_name.txt

for i in {1..10}
do
   echo "Hello"
   date +"%H:%M:%S"
   ps -ef | tail -n +2 | wc -l
#   sleep 5
done

for i in {50..100}
do
   touch "${i}.txt"
done
