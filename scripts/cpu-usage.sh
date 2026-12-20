#!/bin/bash

# Linux Server Automation
# Component: CPU Usage Calculator

# First CPU reading
read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

# Calculate total CPU time
total1=$((user + nice + system + idle + iowait + irq + softirq + steal))

# Calculate idle time
idle1=$((idle + iowait))

# Wait one second
sleep 1

# Second CPU reading
read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

# Calculate total CPU time again
total2=$((user + nice + system + idle + iowait + irq + softirq + steal))

# Calculate idle time again
idle2=$((idle + iowait))

# Calculate differences
total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

# Calculate CPU utilization
if (( total_diff > 0 )); then
    cpu_usage=$(awk -v total="$total_diff" -v idle="$idle_diff" \
        'BEGIN { printf "%.2f", (total-idle)/total*100 }')
else
    cpu_usage="0.00"
fi

echo "=============================="
echo "       CPU USAGE REPORT"
echo "=============================="

echo "CPU Usage: $cpu_usage%"

echo "=============================="
