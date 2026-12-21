#!/bin/bash

# Linux Server Automation
# Component: Server Health Assessment

echo "======================================"
echo "       SERVER HEALTH ASSESSMENT"
echo "======================================"

# CPU INFORMATION

read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))

sleep 1

read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))

total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

cpu_usage=$(awk -v t="$total_diff" -v i="$idle_diff" 'BEGIN {
    if (t > 0) printf "%.2f", ((t-i)/t)*100
    else print "0.00"
}')

# MEMORY INFORMATION

total_mem=$(awk '/MemTotal:/ {print $2}' /proc/meminfo)
available_mem=$(awk '/MemAvailable:/ {print $2}' /proc/meminfo)

used_mem=$((total_mem - available_mem))

memory_usage=$(awk -v u="$used_mem" -v t="$total_mem" 'BEGIN {
    printf "%.2f", (u/t)*100
}')

# DISK INFORMATION

root_disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

windows_disk_usage=$(df -P /mnt/c | awk 'NR==2 {gsub("%","",$5); print $5}')

# HEALTH CLASSIFICATION

classify_health() {

    local value="$1"

    if (( $(echo "$value >= 90" | bc -l) )); then
        echo "CRITICAL"

    elif (( $(echo "$value >= 70" | bc -l) )); then
        echo "WARNING"

    else
        echo "HEALTHY"
    fi
}

cpu_status=$(classify_health "$cpu_usage")
memory_status=$(classify_health "$memory_usage")
root_disk_status=$(classify_health "$root_disk_usage")
windows_disk_status=$(classify_health "$windows_disk_usage")

# DISPLAY RESULTS

echo ""
echo "RESOURCE HEALTH REPORT"
echo "--------------------------------------"

echo ""
echo "CPU USAGE: $cpu_usage%"
echo "CPU STATUS: $cpu_status"

echo ""
echo "MEMORY USAGE: $memory_usage%"
echo "MEMORY STATUS: $memory_status"

echo ""
echo "UBUNTU ROOT DISK USAGE: $root_disk_usage%"
echo "UBUNTU ROOT DISK STATUS: $root_disk_status"

echo ""
echo "WINDOWS DISK USAGE: $windows_disk_usage%"
echo "WINDOWS DISK STATUS: $windows_disk_status"

echo ""
echo "======================================"

if [[ "$cpu_status" == "CRITICAL" || "$memory_status" == "CRITICAL" || "$root_disk_status" == "CRITICAL" || "$windows_disk_status" == "CRITICAL" ]]; then
    overall_status="CRITICAL"
elif [[ "$cpu_status" == "WARNING" || "$memory_status" == "WARNING" || "$root_disk_status" == "WARNING" || "$windows_disk_status" == "WARNING" ]]; then
    overall_status="WARNING"
else
    overall_status="HEALTHY"
fi

echo "OVERALL SERVER STATUS: $overall_status"
echo "======================================"
