#!/bin/bash
  set -e
  set -u
  set -o pipefail

REPORT_FILE="monitor_report.txt"

echo "System Monitoring Report: $(date)" >> "$REPORT_FILE"
echo "----------------------------------------" >> "$REPORT_FILE"
echo "Log Entries:" >> "$REPORT_FILE"

if [ ! -f /var/log/syslog ]; then
    echo "Log file /var/log/syslog does not exist." >> "$REPORT_FILE"
else
    grep -E -i "failed|error" /var/log/syslog >> "$REPORT_FILE"
fi

echo "----------------------------------------" >> "$REPORT_FILE"
echo "Disk Usage Monitoring:" >> "$REPORT_FILE"


DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
if  [ "$DISK_USAGE" -gt 20 ]; then
echo "WARNING! Disk usage exceeds 20%" >> "$REPORT_FILE"
fi
echo "Disk usage is at ${DISK_USAGE}%" >> "$REPORT_FILE"

echo "----------------------------------------" >> "$REPORT_FILE"
echo "CPU Usage Monitoring:" >> "$REPORT_FILE"

CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\):/{print 100 - $8}')
CPU=${CPU_USAGE%.*}
if [ "$CPU" -gt 70 ]; then
echo "WARNING! CPU exceeds 70%" >> "$REPORT_FILE"
fi
echo "CPU Usage is at ${CPU_USAGE}%" >> "$REPORT_FILE"
