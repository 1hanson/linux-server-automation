#!/bin/bash

# Linux Server Automation
# Component: Memory Monitoring

echo "======================================"
echo "       MEMORY MONITORING REPORT"
echo "======================================"

echo ""
echo "MEMORY INFORMATION"
echo "--------------------------------------"

free -h

echo ""
echo "MEMORY UTILIZATION"
echo "--------------------------------------"

# Extract total and available memory
total=$(awk '/MemTotal:/ {print $2}' /proc/meminfo)

available=$(awk '/MemAvailable:/ {print $2}' /proc/meminfo)

# Calculate used memory
used=$((total - available))

# Calculate memory utilization percentage
usage=$(awk -v used="$used" -v total="$total" \
    'BEGIN {printf "%.2f", (used/total)*100}')

echo "Total Memory: $((total / 1024)) MiB"
echo "Used Memory: $((used / 1024)) MiB"
echo "Available Memory: $((available / 1024)) MiB"
echo "Memory Usage: $usage%"

echo ""
echo "SWAP INFORMATION"
echo "--------------------------------------"

free -h | grep Swap

echo ""
echo "======================================"
echo "       MONITORING COMPLETE"
echo "======================================"
