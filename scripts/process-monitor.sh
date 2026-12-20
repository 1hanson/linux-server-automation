#!/bin/bash

# Linux Server Automation
# Component: Process Monitoring

echo "======================================"
echo "       PROCESS MONITORING REPORT"
echo "======================================"

echo ""
echo "TOTAL PROCESS COUNT"
echo "--------------------------------------"

ps -e --no-headers | wc -l

echo ""
echo "RUNNING PROCESSES"
echo "--------------------------------------"

ps -eo pid,ppid,stat,comm | head -15

echo ""
echo "TOP 5 CPU-CONSUMING PROCESSES"
echo "--------------------------------------"

ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -6

echo ""
echo "TOP 5 MEMORY-CONSUMING PROCESSES"
echo "--------------------------------------"

ps -eo pid,user,%mem,rss,comm --sort=-%mem | head -6

echo ""
echo "======================================"
echo "       MONITORING COMPLETE"
echo "======================================"
