# Server Performance Stats

A Bash-based Linux monitoring script that analyzes basic server performance statistics.

Project URL:
https://roadmap.sh/projects/server-stats

## Features

- Total CPU usage
- Total memory usage
- Total disk usage
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

## Technologies Used

- Bash scripting
- Linux / WSL
- awk
- grep
- ps
- top
- free
- df

## How to Run

Make the script executable:

```bash
chmod +x server-stats.sh
```

Run the script:

```bash
./server-stats.sh
```

## Sample Output

```text
==================================
     SERVER PERFORMANCE STATS
==================================

CPU Usage: 2%

Memory Usage:
Total: 7.4Gi
Used : 693Mi
Free : 6.4Gi

Disk Usage:
Total: 250G
Used : 120G
Free : 118G
Usage: 51%
```
