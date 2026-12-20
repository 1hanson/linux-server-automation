# Disk Monitoring in Linux

## 1. What is Disk Monitoring?

Disk monitoring is the process of checking storage capacity, identifying how much space is being used, and detecting when storage is running low.

System administrators monitor disk usage to prevent servers from running out of storage.

## 2. Important Linux Commands

### df -h

Displays filesystem storage information in human-readable format.

```bash
df -h
```

Important columns:

- Filesystem: Storage device or filesystem.
- Size: Total storage capacity.
- Used: Storage already occupied.
- Avail: Available storage.
- Use%: Percentage of storage used.
- Mounted on: Filesystem mount location.

### du -sh

Displays the total size of a directory.

```bash
du -sh ~/linux-server-automation
```

- `du`: Disk usage.
- `-s`: Summary.
- `-h`: Human-readable output.

### du -h --max-depth=1

Displays the sizes of immediate subdirectories.

```bash
du -h --max-depth=1 ~/linux-server-automation
```

Useful for identifying directories consuming the most storage.

### lsblk

Displays block devices and their structure.

```bash
lsblk
```

### df -P

Displays filesystem information in a predictable output format, useful for scripts.

## 3. Disk Monitoring Thresholds

Example monitoring thresholds:

| Usage | Status |
|---|---|
| Below 70% | Normal |
| 70–79% | Attention |
| 80–89% | Warning |
| 90–99% | Critical |
| 100% | Full |

These thresholds can be adjusted depending on server requirements.

## 4. Understanding Mount Points

A mount point is a directory through which a filesystem becomes accessible.

Examples:

- `/`: Linux root filesystem.
- `/mnt/c`: Windows C: drive in WSL.
- `/snap`: Snap application mount location.

Multiple mount points can expose the same underlying storage.

This can produce duplicate alerts in monitoring scripts.

## 5. Disk Monitoring Script

File: `scripts/disk-monitor.sh`

The script performs the following tasks:

1. Displays filesystem information.
2. Checks disk usage.
3. Calculates directory sizes.
4. Displays block devices.
5. Generates disk-space alerts.

## 6. Bash Concepts Practised

- Command substitution.
- Pipes (`|`).
- `awk`.
- Conditional statements (`if`, `else if`).
- Variables.
- Filesystem inspection.
- Command output processing.

## 7. Project Application

Disk monitoring helps system administrators:

- Identify storage shortages.
- Monitor server capacity.
- Investigate large directories.
- Prevent applications from failing because of insufficient storage.
- Generate automated storage alerts.

## 8. Important Lessons

- `df` checks filesystem capacity.
- `du` checks file and directory storage consumption.
- `lsblk` displays block devices.
- A filesystem reporting 100% usage is not always a storage emergency; some read-only filesystems are expected to be full.
- Monitoring scripts must distinguish useful alerts from irrelevant ones.
