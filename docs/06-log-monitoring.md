# Linux Server Automation
## Component 6: Log Monitoring

### 1. Introduction

Log monitoring is the process of examining system log files to understand what is happening inside a Linux system.

Linux records important events, warnings, errors, authentication attempts, and service activities in log files.

System administrators use logs to:
- Identify system errors.
- Investigate service failures.
- Monitor system activities.
- Troubleshoot problems.
- Detect suspicious activities.

### 2. Important Log Locations

| Location | Purpose |
|---|---|
| `/var/log/syslog` | General system messages |
| `/var/log/auth.log` | Authentication and login events |
| `/var/log/kern.log` | Kernel messages |
| `/var/log/dmesg` | Kernel startup messages |
| `/var/log/apt/` | Package management logs |
| `/var/log/nginx/` | Nginx web server logs |
| `/var/log/journal/` | Persistent systemd journal data |

### 3. Important Commands

**List log files:**

```bash
ls -lah /var/log
```

**Display the latest log entries:**

```bash
tail -n 10 /var/log/syslog
```

**Search for errors:**

```bash
grep -in "error" /var/log/syslog
```

**Search for multiple error-related terms:**

```bash
grep -inE "error|failed|failure" /var/log/syslog
```

**Check system logs using systemd:**

```bash
journalctl -n 20 --no-pager
```

**Display error-level messages:**

```bash
journalctl -p err -n 10 --no-pager
```

**Display warning-level messages and more severe messages:**

```bash
journalctl -p warning -n 10 --no-pager
```

### 4. Understanding Log Priorities

| Number | Priority | Description |
|---|---|---|
| 0 | Emergency | System is unusable |
| 1 | Alert | Immediate action required |
| 2 | Critical | Critical condition |
| 3 | Error | Error condition |
| 4 | Warning | Warning condition |
| 5 | Notice | Normal but significant event |
| 6 | Info | Informational message |
| 7 | Debug | Debugging information |

### 5. Log Monitoring Script

Project script:

`scripts/log-monitor.sh`

The script performs the following operations:

1. Displays system log size.
2. Displays the latest 10 system log entries.
3. Counts lines containing the word `error`.
4. Counts lines containing the word `warning`.
5. Displays the latest five error-related messages.

Run the script:

```bash
./scripts/log-monitor.sh
```

### 6. Understanding Important Commands

**du -h**

Displays the size of a file or directory in a human-readable format.

```bash
du -h /var/log/syslog
```

**grep -ci**

Counts matching lines without considering uppercase or lowercase differences.

```bash
grep -ci "error" /var/log/syslog
```

**tail -n 5**

Displays the last five lines of a file or command output.

**journalctl -p err**

Displays journal messages with error priority and more severe priorities.

### 7. Practical Investigation

During this project, we investigated actual system logs and discovered:

- WSL startup errors.
- DNS resolution errors.
- Docker container startup messages.
- Journal files that had not been shut down cleanly.
- Warnings from system services.

We also investigated Docker using:

```bash
systemctl status docker --no-pager
docker ps -a
journalctl -u docker -n 30 --no-pager
systemctl --failed
```

Docker was running, and systemd reported no failed units during the investigation.

### 8. Important Lessons

- Logs help administrators understand system behaviour.
- An error message does not automatically mean a service is currently broken.
- `grep` searches message text, while `journalctl -p` filters by actual journal priority.
- Log rotation prevents log files from growing indefinitely.
- Always investigate errors before attempting to fix them.

### 9. Project Files

```text
linux-server-automation/
├── scripts/
│   └── log-monitor.sh
├── logs/
├── reports/
└── docs/
    └── 06-log-monitoring.md
```

**Component Status:** Completed — initial log monitoring and investigation.
