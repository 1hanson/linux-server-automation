#!/bin/bash

# Linux Server Automation
# Component: Disk Monitoring and Alerting

echo "======================================"
echo "         DISK MONITORING REPORT"
echo "======================================"

echo ""
echo "FILESYSTEM INFORMATION"
echo "--------------------------------------"

df -h

echo ""
echo "DISK SPACE ALERTS"
echo "--------------------------------------"

check_disk() {
    local mountpoint="$1"

    df -P "$mountpoint" | awk -v mount="$mountpoint" '
    NR == 2 {
        usage = $5
        gsub("%", "", usage)

        filesystem = $1

        if (usage >= 90) {
            status = "CRITICAL"
        }
        else if (usage >= 80) {
            status = "WARNING"
        }
        else if (usage >= 70) {
            status = "ATTENTION"
        }
        else {
            status = "HEALTHY"
        }

        printf "%s: %s is at %s%% usage (mounted on %s)\n", status, filesystem, usage, mount
    }
    '
}

check_disk "/"
check_disk "/mnt/c"

echo ""
echo "PROJECT DIRECTORY SIZE"
echo "--------------------------------------"

du -sh ~/linux-server-automation

echo ""
echo "DIRECTORY BREAKDOWN"
echo "--------------------------------------"

du -h --max-depth=1 ~/linux-server-automation

echo ""
echo "======================================"
echo "       MONITORING COMPLETE"
echo "======================================"
