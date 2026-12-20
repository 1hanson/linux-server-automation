#!/bin/bash

# Linux Server Automation
# Component: System Information Collector

echo "================================="
echo "   LINUX SERVER AUTOMATION"
echo "================================="

echo ""
echo "Hostname"
hostname

echo ""
echo "Operating System"
grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2- | tr -d '"'

echo ""
echo "Kernel Version"
uname -r

echo ""
echo "System Architecture"
uname -m

echo ""
echo "System Uptime"
uptime -p

echo ""
echo "====================================="
echo "    INFORMATION COMPLETE"
echo "====================================="
