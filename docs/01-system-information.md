# Component 1: System Information

## Overview

This component collects essential information about the Linux operating environment.

## Script

`scripts/system-info.sh`

## Information collected

- Hostname
- Operating system
- Kernel version
- System architecture
- System uptime

## Linux commands used

| Command | Purpose |
|---|---|
| `hostname` | Displays the system hostname |
| `lsb_release -a` | Displays Linux distribution information |
| `uname -r` | Displays the kernel version |
| `uname -m` | Displays system architecture |
| `uptime` | Displays how long the system has been running |

## Execution

```bash
./scripts/system-info.sh
```

## Expected outcome

The script generates a system information report that helps administrators identify the operating environment.
