# Automated Home Lab Monitoring Script (`lab_monitor.sh`)

A lightweight Bash monitoring script running on **Ubuntu 26.04.1 LTS** (`ubuntu-srv`) that automatically checks ICMP reachability across my virtualized Windows Server and Linux home lab, logs local system health metrics, and runs on a recurring `cron` schedule.

## Environment
- **Monitoring Host:** `ubuntu-srv` (Ubuntu 26.04.1 LTS — `192.168.242.51`)
- **Monitored Target:** `DC01` (Windows Server 2025 Domain Controller — `192.168.242.10`)
- **Remote Access:** OpenSSH Server (managed from Windows PowerShell)
- **Automation:** User `cron` job running every 5 minutes (`*/5 * * * *`)

## What the Script Monitors
- **ICMP Connectivity:** Pings `192.168.242.10` (`DC01`) and `192.168.242.51` (`ubuntu-srv`) and logs `[OK]` or `[WARN]` with timestamps.
- **System Uptime:** Records current server uptime (`uptime -p`).
- **Service Status:** Checks whether `ssh` is active via `systemctl is-active ssh`.
- **Resource Usage:** Captures memory usage (`free -h`) and root disk usage (`df -h /`).
- **Persistent Logging:** Appends timestamped health reports to `~/ssh-lab-monitor/lab_monitor.log`.

## Automation Setup (`cron`)
    */5 * * * * /bin/bash /home/dhirendra/ssh-lab-monitor/lab_monitor.sh

## Verification Screenshot
![Lab Monitor Output](UbuntuP3.png)
