#!/bin/bash

echo "==============================="
echo " SERVER PERFORMANCE STATS "
echo "==============================="

cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')


total_mem=$(free -h | grep Mem | awk '{print $2}')
used_mem=$(free -h | grep Mem | awk '{print $3}')
free_mem=$(free -h | grep Mem | awk '{print $4}')

echo ""
echo "CPU Usage: $cpu_usage%"

echo ""
echo "Memory Usage:"
echo "Total: $total_mem"
echo "Used : $used_mem"
echo "Free : $free_mem"


total_disk=$(df -h / | grep / | awk '{print $2}')
used_disk=$(df -h / | grep / | awk '{print $3}')
free_disk=$(df -h / | grep / | awk '{print $4}')
disk_percent=$(df -h / | grep / | awk '{print $5}')

echo ""
echo "Disk Usage:"
echo "Total: $total_disk"
echo "Used : $used_disk"
echo "Free : $free_disk"
echo "Usage: $disk_percent"

echo ""
echo "Top 5 Processes by CPU Usage:"
ps aux --sort=-%cpu | head -6

echo ""
echo "Top 5 Processes by Memory Usage:"
ps aux --sort=-%mem | head -6
