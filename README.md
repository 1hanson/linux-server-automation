# Linux Server Automation

A Linux server monitoring and automation toolkit built with **Bash and Go**. It collects system information, monitors CPU, memory and disk utilization, inspects processes and logs, assesses server health, and generates consolidated monitoring reports.

The project combines practical Linux system administration with Go application development.

## Project Overview

Linux Server Automation automates common Linux server monitoring tasks using Bash scripts and a Go command-line interface.

The Bash scripts collect and analyze system information using native Linux utilities. A Go CLI provides a centralized interface for executing individual monitoring components or running the complete monitoring suite.

The project was developed and tested on Ubuntu running under Windows Subsystem for Linux (WSL2).

## Features

### 1. System Information
- Hostname identification
- Operating system information
- Kernel version
- System architecture
- System uptime

### 2. CPU Monitoring
- Available CPU cores
- CPU model and architecture
- CPU utilization
- System load averages

### 3. Memory Monitoring
- Total memory
- Used and available memory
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

### 7. Server Health Assessment
- CPU health classification
- Memory health classification
- Disk health classification
- Overall server health status

### 8. Go Command-Line Interface
- Centralized monitoring commands
- Bash script execution through Go
- Automatic script path resolution
- Command validation
- Execution error handling
- Application version information

### 9. Centralized Monitoring
- Executes all monitoring components
- Tracks successful and failed executions
- Generates timestamped reports
- Stores reports in the `reports/` directory

## Project Structure

```text
linux-server-automation/
│
├── cmd/
│   └── monitor/
│       └── main.go
│
├── internal/
│   └── monitor/
│       ├── monitor.go
│       └── monitor_test.go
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
├── logs/
├── reports/
├── go.mod
├── README.md
└── .gitignore
```

## Requirements

- Linux environment or WSL2
- Bash
- Go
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
git clone https://github.com/1hanson/linux-server-automation.git
```

Enter the project directory:

```bash
cd linux-server-automation
```

Make the Bash scripts executable:

```bash
chmod +x scripts/*.sh
```

Build the Go CLI:

```bash
go build -o linux-monitor ./cmd/monitor
```

## Usage

The Go CLI is the primary interface for running monitoring operations.

### Available Commands

| Command | Description |
|---|---|
| `system` | Display system information |
| `cpu` | Monitor CPU utilization |
| `memory` | Monitor memory utilization |
| `disk` | Monitor disk usage |
| `processes` | Monitor running processes |
| `logs` | Analyze system logs |
| `health` | Assess server health |
| `all` | Run all monitoring components |
| `help` | Display available commands |
| `version` | Display application version |

### Examples

Display application version:

```bash
./linux-monitor version
```

Monitor CPU:

```bash
./linux-monitor cpu
```

Monitor memory:

```bash
./linux-monitor memory
```

Assess server health:

```bash
./linux-monitor health
```

Run the complete monitoring suite:

```bash
./linux-monitor all
```

Display available commands:

```bash
./linux-monitor help
```

### Running Individual Bash Scripts

The monitoring scripts can also be executed independently:

```bash
./scripts/system-info.sh
./scripts/cpu-monitor.sh
./scripts/memory-monitor.sh
./scripts/disk-monitor.sh
./scripts/process-monitor.sh
./scripts/log-monitor.sh
./scripts/health-check.sh
```

## Reports

Generated monitoring reports are stored in:

```text
reports/
```

Reports include timestamps in their filenames, allowing monitoring results from different executions to be retained and reviewed.

## Health Classification

The project uses the following resource utilization thresholds:

| Resource utilization | Health status |
|---|---|
| Below 70% | HEALTHY |
| 70%–89% | WARNING |
| 90% and above | CRITICAL |

These thresholds are configurable and intended for this project's monitoring demonstration.

## Testing

Run the Go unit tests:

```bash
go test -v ./...
```

Run static analysis:

```bash
go vet ./...
```

Build the application:

```bash
go build -o linux-monitor ./cmd/monitor
```

The monitoring commands can also be tested individually using the CLI.

## Technologies and Concepts

- Go
- Bash scripting
- Linux command-line utilities
- Linux process management
- CPU and memory monitoring
- Filesystem monitoring
- Linux virtual filesystems (`/proc`)
- System log analysis
- Error handling
- Unit testing
- Git and GitHub
- Linux system administration

## Current Limitations

- Developed and tested primarily in Ubuntu on WSL2.
- Monitoring reports are generated locally.
- Alerts are displayed in terminal output rather than sent through email or messaging services.
- Monitoring is currently executed manually; scheduled monitoring is not yet implemented.
- Health thresholds are project-defined rather than universal production standards.

## Future Improvements

- Automated monitoring through cron or systemd timers.
- Email or messaging alerts.
- Historical resource usage tracking.
- Structured log analysis.
- Support for additional Linux distributions.
- Remote server monitoring.

## Author

**ALIEN DEV WORKS**

Linux System Administration | Bash Scripting | Go Development | Cloud Engineering

## Project Status

Core Bash monitoring components and Go CLI implemented, documented, and tested.
