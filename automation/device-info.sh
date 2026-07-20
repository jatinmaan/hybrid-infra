#1/bin/bash
echo "=== System Information Report ==="
echo "================================="
Host=$(hostname)
Current_user=$(whoami)
echo "Hostname= $Host"
echo "User= $Current_user"
echo "Disk useage ="
df -h
UPTIME=$(uptime)
echo "Uptime: $UPTIME"
