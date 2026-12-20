#!/bin/bash

# Linux Server Automation
# Component: Log Monitoring

echo "======================================"
echo "         LOG MONITORING REPORT"
echo "======================================"

echo ""
echo "SYSTEM LOG INFORMATION"
echo "--------------------------------------"

echo "System Log Size:"
du -h /var/log/syslog

echo ""
echo "RECENT SYSTEM LOG ENTRIES"
echo "--------------------------------------"

tail -n 10 /var/log/syslog

echo ""
echo "ERROR COUNT"
echo "--------------------------------------"

errors=$(grep -ci "error" /var/log/syslog)

echo "Total Errors: $errors"

echo ""
echo "WARNING COUNT"
echo "--------------------------------------"

warnings=$(grep -ci "warning" /var/log/syslog)

echo "Total Warnings: $warnings"

echo ""
echo "RECENT ERROR MESSAGES"
echo "--------------------------------------"

grep -i "error" /var/log/syslog | tail -n 5

echo ""
echo "======================================"
echo "        MONITORING COMPLETE"
echo "======================================"
