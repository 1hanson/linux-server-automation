# Component 8: Server Health Assessment

## 1. Overview

The Server Health Assessment component evaluates important system resources and determines the overall health status of the environment.

It monitors:

- CPU utilization
- Memory utilization
- Ubuntu root disk usage
- Windows C: disk usage

## 2. Script Location

`scripts/health-check.sh`

## 3. CPU Assessment

The script reads CPU statistics from:

`/proc/stat`

It takes two readings one second apart and calculates CPU utilization using the difference between the readings.

This provides a more meaningful CPU usage measurement than a single cumulative reading.

## 4. Memory Assessment

The script reads memory information from:

`/proc/meminfo`

It uses:

- MemTotal: Total physical memory available to the system.
- MemAvailable: Estimated memory available for new applications without swapping.

Memory usage is calculated as:

`Used Memory = Total Memory - Available Memory`

## 5. Disk Assessment

The script monitors two filesystems:

| Filesystem | Mount point |
|---|---|
| Ubuntu root | `/` |
| Windows C: | `/mnt/c` |

It obtains disk utilization using `df`.

## 6. Health Classification

The project uses these thresholds:

| Resource usage | Classification |
|---|---|
| Below 70% | HEALTHY |
| 70%–89% | WARNING |
| 90% and above | CRITICAL |

These are project-defined thresholds and can be adjusted according to operational requirements.

## 7. Overall Health Status

The script combines individual resource classifications.

- If any monitored resource is CRITICAL, overall status becomes CRITICAL.
- Otherwise, if any resource is WARNING, overall status becomes WARNING.
- If all monitored resources are HEALTHY, overall status becomes HEALTHY.

The overall status reflects the most severe condition detected among the monitored resources.

## 8. Execution

Run:

```bash
./scripts/health-check.sh
```

## 9. Example Assessment

```text
CPU USAGE: 5.02%
CPU STATUS: HEALTHY

MEMORY USAGE: 59.28%
MEMORY STATUS: HEALTHY

UBUNTU ROOT DISK: 4%
STATUS: HEALTHY

WINDOWS C: DISK: 96%
STATUS: CRITICAL

OVERALL SERVER STATUS: CRITICAL
```

Actual readings will vary depending on system activity.

## 10. Project Outcome

The health assessment component provides a consolidated view of system resource conditions and identifies potentially critical resource constraints.

It demonstrates how Linux system information can be collected, analyzed, classified, and presented through a Bash automation script.
