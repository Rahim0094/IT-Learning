#!/bin/bash

read -p "Enter IP address or domain: " host
fail_count=0

while true
do
	result=$(ping -c 1 "$host" 2>&1)
	status=$?
	
	if [[ $status -eq 0 ]]
	then
		echo "Ping successful"
		fail_count=0

		ping_time=$(echo "$result" | awk -F'time[=<]' '/time[=<]/{split($2,a," "); print a[1]; exit}')

		if [[ -n "$ping_time" ]] && awk -v t="$ping_time" 'BEGIN { exit !(t > 100) }'
		then
			echo "WARNING: Ping time is above 100 ms! ($ping_time ms)"
		fi
	else
		echo "Ping failed"
		((fail_count++))

		if [[ $fail_count -eq 3 ]]
		then
			echo "WARNING: 3 consecutive ping failures!"
		fi
	fi
	sleep 1
done
