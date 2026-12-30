#!/usr/bin/env bash
set -u

LOG_FILE="$HOME/ssh-lab-monitor/lab_monitor.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
TARGETS=("192.168.242.10" "192.168.242.51")

echo "========================================" >> "$LOG_FILE"
echo "[$TIMESTAMP] Starting Home Lab Health Check" >> "$LOG_FILE"

for HOST in "${TARGETS[@]}"; do
    if ping -c 1 -W 2 "$HOST" > /dev/null 2>&1; then
        echo "[$TIMESTAMP] [OK]   $HOST is reachable via ICMP" >> "$LOG_FILE"
    else
        echo "[$TIMESTAMP] [WARN] $HOST is NOT reachable via ICMP" >> "$LOG_FILE"
    fi
done

echo "--- Local Ubuntu Server (ubuntu-srv) Metrics ---" >> "$LOG_FILE"
echo "Uptime: $(uptime -p)" >> "$LOG_FILE"
echo "SSH Service: $(systemctl is-active ssh)" >> "$LOG_FILE"
free -h | awk 'NR==2 {print "Memory: " $3 " used / " $2 " total"}' >> "$LOG_FILE"
df -h / | awk 'NR==2 {print "Disk (/): " $3 " used / " $2 " (" $5 ")"}' >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

cat "$LOG_FILE" | tail -n 12
