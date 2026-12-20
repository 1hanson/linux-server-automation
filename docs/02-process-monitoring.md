# Component 2: Process Monitoring

## Overview

Process monitoring helps administrators inspect running processes, identify resource-intensive applications and manage processes.

## Script

`scripts/process-monitor.sh`

## Information collected

- Total process count
- Running process information
- Top five CPU-consuming processes
- Top five memory-consuming processes

## Linux commands used

| Command | Purpose |
|---|---|
| `ps` | Displays process information |
| `wc -l` | Counts lines |
| `head` | Displays the first lines |
| `--sort=-%cpu` | Sorts processes by CPU consumption |
| `--sort=-%mem` | Sorts processes by memory consumption |

## Process management

Linux provides signals for controlling processes.

| Signal | Purpose |
|---|---|
| SIGTERM | Requests graceful termination |
| SIGKILL | Forces termination |
| SIGSTOP | Suspends a process |
| SIGCONT | Resumes a suspended process |
| SIGINT | Interrupts a process |

## Execution

```bash
./scripts/process-monitor.sh
```

## Expected outcome

The script provides an overview of running processes and identifies applications consuming significant system resources.
