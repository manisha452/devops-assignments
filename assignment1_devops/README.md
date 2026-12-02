# Assignment 1: Linux Shell Scripting

Two bash scripts for system monitoring and log analysis.

## Scripts

### sysinfo.sh
Prints hostname, date/time, logged-in user, disk usage, memory usage, and top 5 processes by memory. Also saves output to a dated file (`sysinfo_YYYY-MM-DD.txt`).

```bash
bash sysinfo.sh
```

**Sample output:**
```
===== System Info: Wed Dec  2 14:42:31 UTC 2026 =====

Hostname:      DESKTOP-7QGVLHF
Date/Time:     Wed Dec  2 14:42:31 UTC 2026
Logged-in user: manisha

--- Disk Usage (/) ---
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdc       1007G  2.7G  954G   1% /

--- Memory Usage ---
               total        used        free      shared  buff/cache   available
Mem:           5.7Gi       654Mi       4.0Gi        26Mi       1.3Gi       5.0Gi
Swap:          2.0Gi          0B       2.0Gi

--- Top 5 Processes by Memory ---
USER      PID  %CPU  %MEM  VSZ      RSS    TTY  STAT  START  TIME  COMMAND                                                                                        
root      198  0.0   0.3   107024   22528  ?    Ssl   13:59  0:00  /usr/bin/python3                   /usr/share/unattended-upgrades/unattended-upgrade-shutdown  --wait-for-signal
root      52   0.0   0.2   50432    16360  ?    S<s   13:59  0:00  /usr/lib/systemd/systemd-journald                                                              
root      167  0.0   0.2   1755840  13956  ?    Ssl   13:59  0:00  /usr/libexec/wsl-pro-service       -vv                                                         
root      1    0.0   0.2   21732    13004  ?    Ss    13:59  0:00  /sbin/init                                                                                     
systemd+  139  0.0   0.2   21452    11964  ?    Ss    13:59  0:00  /usr/lib/systemd/systemd-resolved                                                              

Output saved to sysinfo_2026-12-02.txt
```

### log_report.sh
Takes a log file as an argument and prints total requests, 404 error count, and top 3 IPs.

```bash
bash log_report.sh /path/to/access.log
```

If no file is provided:
```
Usage: ./log_report.sh <log-file>
```

**Sample output:**
```
===== Log Report: /mnt/d/devops-1/assignment1_devops/log_report.sh =====

Total requests:  21
404 errors:      1

--- Top 3 IP Addresses ---
echo - 8 requests
 - 4 requests
if - 2 requests
```

## Cron — run sysinfo.sh every hour

Add this line with `crontab -e`:

```
0 * * * * /full/path/to/sysinfo.sh
```
