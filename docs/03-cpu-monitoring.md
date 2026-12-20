# CPU Monitoring in Linux

## 1. What is CPU Monitoring?

CPU monitoring is the process of observing how much of a
computer's processing capacity is being used.

System administrators use CPU monitoring to identify
heavy workloads, performance problems and resource-hungry
applications.

## 2. Important Linux Commands

### nproc
Displays the number of available processing units.

Example:
nproc

### lscpu
Displays CPU architecture and processor information.

Example:
lscpu

### /proc/stat
Contains cumulative CPU activity counters.

Example:
cat /proc/stat

### uptime
Displays system uptime and load averages.

Example:
uptime

## 3. Understanding CPU Statistics

The aggregate CPU row in /proc/stat contains:

- user: Normal application CPU time.
- nice: CPU time for processes with adjusted priority.
- system: Kernel CPU time.
- idle: Idle CPU time.
- iowait: Time waiting for input/output.
- irq: Hardware interrupt time.
- softirq: Software interrupt time.
- steal: CPU time taken by other virtual machines.
- guest: Guest virtual CPU time.
- guest_nice: Niced guest virtual CPU time.

These values are cumulative CPU time counters measured
in clock ticks.

## 4. Understanding Load Average

Load average represents the average number of tasks
running or waiting for CPU time, plus tasks in
uninterruptible sleep.

Linux displays three values:

- 1-minute average.
- 5-minute average.
- 15-minute average.

## 5. Project Application

The Linux Server Automation project uses Bash scripts
to collect CPU information and system load.

Script:
scripts/cpu-monitor.sh
## 6. Calculating CPU Utilization

CPU utilization measures the percentage of CPU time
spent doing work during a specific interval.

Two readings from /proc/stat are required.

### Calculation

CPU Busy Time = Total CPU Time - Idle CPU Time

CPU Utilization = (CPU Busy Time / Total CPU Time) * 100

### Example

First reading:
user = 100
system = 50
idle = 800

Second reading:
user = 120
system = 60
idle = 820

Differences:
user = 20
system = 10
idle = 20

Total difference = 50
Busy difference = 30

CPU Utilization = (30 / 50) * 100

Result = 60%

### Project Implementation

Script:
scripts/cpu-usage.sh

The script:
1. Collects the first CPU reading.
2. Waits one second.
3. Collects the second CPU reading.
4. Calculates the differences.
5. Calculates CPU utilization.
6. Displays the result as a percentage.

Bash handles integer arithmetic, while awk handles
the decimal calculation.

## 7. Combining CPU Monitoring Components

The CPU monitoring tool combines multiple Linux commands
and Bash operations into one script.

### Information collected

1. Available CPU processing units.
2. CPU architecture.
3. CPU model.
4. CPU utilization percentage.
5. System load averages.
6. System uptime.

### Important Bash Concept: Command Substitution

Command substitution allows a command's output to be
stored in a variable or inserted into another command.

Syntax:

$(command)

Example:

echo "Available CPU Cores: $(nproc)"

The command nproc executes and its output is inserted
into the echo statement.

### Final Script

scripts/cpu-monitor.sh

The script collects CPU specifications, calculates
CPU utilization and displays system load information.
## 8. Completed CPU Monitoring Tool

The CPU monitoring component has been successfully
implemented.

### Script

scripts/cpu-monitor.sh

### Features

- Detects available CPU processing units.
- Displays CPU architecture.
- Displays processor model.
- Calculates CPU utilization.
- Displays system uptime.
- Displays system load averages.

### Example Output

CPU INFORMATION
Available CPU Cores: 8
Architecture: x86_64

CPU UTILIZATION
CPU Usage: 1.24%

SYSTEM LOAD
Load average: 0.28, 0.25, 0.25

### Skills Practiced

- Bash variables
- Command substitution
- Input redirection
- Arithmetic expansion
- Conditional statements
- Pipes and grep
- Awk calculations
- Reading Linux system information
- CPU utilization calculations

Status: COMPLETED
