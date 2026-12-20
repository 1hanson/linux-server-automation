# Component 7: Centralized Monitoring

## 1. Overview

The centralized monitoring component combines individual Linux monitoring scripts into one execution system.

Instead of running each monitoring script manually, `monitor.sh` executes all components and generates a timestamped system report.

## 2. Script Location

`scripts/monitor.sh`

## 3. Monitoring Components

The central monitoring script executes:

1. System Information
2. CPU Monitoring
3. Memory Monitoring
4. Disk Monitoring
5. Process Monitoring
6. Log Monitoring
7. Server Health Assessment

## 4. Key Bash Concepts

### Variables

Variables store reusable information.

Example:

```bash
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
```

This dynamically identifies the project directory.

### Functions

Functions allow reusable commands to be grouped together.

Example:

```bash
run_component() {
    local script="$1"
    "$SCRIPT_DIR/$script"
}
```

### Conditional Statements

The script checks whether each monitoring script exists and is executable.

### Exit Status

Linux commands return exit statuses.

- `0`: Successful execution.
- Nonzero: Execution failure.

### Tee

The `tee` command displays output while saving it to a report file.

## 5. Report Generation

Reports are saved inside:

`reports/`

Example:

`server-report-2026-12-20_05-51-28.txt`

Each report includes system information, resource usage, monitoring results and execution summaries.

## 6. Execution Summary

The central monitoring system tracks:

- Total components executed.
- Successful components.
- Failed components.

## 7. Important Distinction

Successful script execution does not necessarily mean the server is healthy.

The execution summary measures whether monitoring scripts ran successfully.

The health assessment evaluates the actual condition of monitored resources.

## 8. Execution

Run the monitoring system using:

```bash
./scripts/monitor.sh
```

## 9. Project Outcome

The centralized monitoring system successfully integrates seven monitoring components and generates timestamped system reports.
