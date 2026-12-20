# Memory Monitoring in Linux

## 1. What is RAM?

RAM (Random Access Memory) is temporary storage
used by running programs and processes.

## 2. Important Linux Memory Commands

### free -h
Displays memory usage in a human-readable format.

### cat /proc/meminfo
Displays detailed memory information.

### top
Displays running processes and their resource usage.

## 3. Important Memory Metrics

- MemTotal: Total available memory.
- MemFree: Completely unused memory.
- MemAvailable: Estimated memory available for new applications.
- Buffers: Memory used for certain I/O operations.
- Cached: Memory used to cache file data.
- SwapTotal: Total swap space.
- SwapFree: Available swap space.

## 4. What is Swap?

Swap is disk-backed memory used when Linux needs
additional memory beyond physical RAM.

It is slower than RAM.

## 5. Memory Monitoring Script

File: scripts/memory-monitor.sh

The script:

1. Displays memory information.
2. Extracts total memory.
3. Extracts available memory.
4. Calculates estimated used memory.
5. Calculates memory utilization percentage.
6. Displays swap information.

## 6. Bash Concepts Practised

- Variables
- Command substitution
- awk
- Arithmetic expansion
- Input redirection
- Pipes
- grep

## 7. Project Application

This component helps administrators monitor
server memory usage and identify potential
memory pressure.
