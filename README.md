# Linux Server Automation

A Bash-based Linux server monitoring and health assessment toolkit designed to collect system information, monitor resource utilization, inspect processes and logs, and generate consolidated server health reports.

## Project Overview

Linux Server Automation is a practical system administration project that demonstrates how Bash scripting can automate common Linux monitoring tasks.

The toolkit collects information from Linux system utilities and virtual filesystems, analyzes resource utilization, identifies potential resource constraints, and generates timestamped monitoring reports.

The project was developed and tested in Ubuntu running under Windows Subsystem for Linux (WSL2).

## Features

### 1. System Information
- Hostname identification
- Operating system information
- Kernel version
- System architecture
- System uptime

### 2. CPU Monitoring
- CPU core information
- CPU utilization
- CPU architecture and model
- System load averages

### 3. Memory Monitoring
- Total memory
- Used memory
- Available memory
- Memory utilization percentage
- Swap utilization

### 4. Disk Monitoring
- Filesystem utilization
- Disk space alerts
- Project directory size
- Directory-level storage breakdown
- Ubuntu and Windows filesystem monitoring

### 5. Process Monitoring
- Total process count
- Process identification
- Top CPU-consuming processes
- Top memory-consuming processes

### 6. Log Monitoring
- System log size
- Recent system log entries
- Error and warning keyword counts
- Recent error messages

Note: Error and warning counts are keyword-based matches, not confirmed incident counts.

### 7. Centralized Monitoring
- Executes all monitoring components
- Tracks successful and failed executions
- Generates timestamped reports
- Saves reports in the `reports/` directory

### 8. Server Health Assessment
- CPU health classification
- Memory health classification
- Disk health classification
- Overall server health status

## Project Structure

```text
linux-server-automation/
│
├── cmd/
│   └── monitor/
│
├── internal/
│   └── monitor/
│
├── scripts/
│   ├── system-info.sh
│   ├── cpu-monitor.sh
│   ├── cpu-usage.sh
│   ├── memory-monitor.sh
│   ├── disk-monitor.sh
│   ├── process-monitor.sh
│   ├── log-monitor.sh
│   ├── monitor.sh
│   └── health-check.sh
│
├── logs/
├── reports/
│
├── docs/
│   ├── 01-system-information.md
│   ├── 02-process-monitoring.md
│   ├── 03-cpu-monitoring.md
│   ├── 04-memory-monitoring.md
│   ├── 05-disk-monitoring.md
│   ├── 06-log-monitoring.md
│   ├── 07-centralized-monitoring.md
│   └── 08-server-health-assessment.md
│
├── .gitignore
└── README.md
```

## Requirements

The project requires:

- Linux environment
- Bash
- `awk`
- `df`
- `free`
- `ps`
- `du`
- `grep`
- `tail`
- `tee`
- `bc`

## Installation

Clone the repository:

```bash
git clone <repository-url>
```

Enter the project directory:

```bash
cd linux-server-automation
```

Give the scripts execution permissions:

```bash
chmod +x scripts/*.sh
```

## Usage

Run individual monitoring components:

```bash
./scripts/system-info.sh
./scripts/cpu-monitor.sh
./scripts/memory-monitor.sh
./scripts/disk-monitor.sh
./scripts/process-monitor.sh
./scripts/log-monitor.sh
./scripts/health-check.sh
```

Run the complete monitoring system:

```bash
./scripts/monitor.sh
```

Generated reports are stored in:

```text
reports/
```

Each report includes a timestamp in its filename.

## Health Classification

The project uses the following resource utilization thresholds:

| Resource utilization | Health status |
|---|---|
| Below 70% | HEALTHY |
| 70%–89% | WARNING |
| 90% and above | CRITICAL |

These thresholds are configurable and intended for this project's monitoring demonstration.

## Technologies and Linux Concepts

- Bash scripting
- Linux command-line utilities
- Process management
- CPU and memory monitoring
- Filesystem monitoring
- Linux virtual filesystems (`/proc`)
- System log analysis
- Git and GitHub
- Linux system administration

## Current Limitations

- Designed and tested primarily in Ubuntu on WSL2.
- Monitoring reports are generated locally.
- Alerts are displayed in terminal output rather than sent through email or messaging services.
- Monitoring is currently executed manually; scheduled monitoring is not yet implemented.
- Health thresholds are project-defined rather than universal production standards.

## Future Improvements

- Integrate the monitoring system with a Go command-line application.
- Add automated monitoring through cron or systemd timers.
- Implement email or messaging alerts.
- Improve log analysis using structured log priorities.
- Add historical resource usage tracking.
- Support additional Linux distributions.

## Author

**ALIEN DEV WORKS**

Linux System Administration | Bash Scripting | Go Development | Cloud Engineering

## Project Status

Core Bash monitoring components implemented, documented, tested, and version-controlled.
