#!/bin/bash

# Linux Server Automation
# Component: CPU Monitoring Tool

echo "======================================"
echo "        CPU MONITORING REPORT"
echo "======================================"

echo ""
echo "CPU INFORMATION"
echo "--------------------------------------"

echo "Available CPU Cores: $(nproc)"

lscpu | grep -E '^(Architecture|Model name):'

echo ""
echo "CPU UTILIZATION"
echo "--------------------------------------"

# First CPU reading
read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))

# Wait one second
sleep 1

# Second CPU reading
read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))

# Calculate differences
total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

# Calculate CPU usage
if (( total_diff > 0 )); then
    cpu_usage=$(awk -v total="$total_diff" -v idle="$idle_diff" \
        'BEGIN { printf "%.2f", (total-idle)/total*100 }')
else
    cpu_usage="0.00"
fi

echo "CPU Usage: $cpu_usage%"

echo ""
echo "SYSTEM LOAD"
echo "--------------------------------------"

uptime

echo ""
echo "======================================"
echo "       MONITORING COMPLETE"
echo "======================================"
