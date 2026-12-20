#!/bin/bash

# Linux Server Automation
# Component: Centralized Monitoring

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT_DIR="$PROJECT_DIR/scripts"
REPORT_DIR="$PROJECT_DIR/reports"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/server-report-$TIMESTAMP.txt"

mkdir -p "$REPORT_DIR"

TOTAL=0
SUCCESS=0
FAILED=0

run_component() {

    local script="$1"

    TOTAL=$((TOTAL + 1))

    echo ""
    echo "======================================"
    echo "RUNNING: $script"
    echo "======================================"

    if [[ ! -x "$SCRIPT_DIR/$script" ]]; then

        echo "STATUS: FAILED - Script missing or not executable."
        FAILED=$((FAILED + 1))
        return

    fi

    if "$SCRIPT_DIR/$script"; then

        echo "STATUS: SUCCESS"
        SUCCESS=$((SUCCESS + 1))

    else

        echo "STATUS: FAILED - Execution error."
        FAILED=$((FAILED + 1))

    fi
}

{

    echo "======================================"
    echo "     LINUX SERVER HEALTH REPORT"
    echo "======================================"

    echo "Hostname: $(hostname)"
    echo "Date: $(date)"
    echo ""

    run_component "system-info.sh"
    run_component "cpu-monitor.sh"
    run_component "memory-monitor.sh"
    run_component "disk-monitor.sh"
    run_component "process-monitor.sh"
    run_component "log-monitor.sh"
    run_component "health-check.sh"

    echo ""
    echo "======================================"
    echo "       EXECUTION SUMMARY"
    echo "======================================"

    echo "Total Components: $TOTAL"
    echo "Successful: $SUCCESS"
    echo "Failed: $FAILED"

    echo ""
    echo "Report generated: $(date)"

} 2>&1 | tee "$REPORT_FILE"

echo ""
echo "Report saved to: $REPORT_FILE"
