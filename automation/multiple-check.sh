#!/bin/bash
Devices=("8.8.8.8" "1.1.1.1" "192.168.1.1")

echo "Device Status Check"
echo ""

for device in "${Devices[@]}"; do
   if ping -c 2 -W 1 "$device" > /dev/null 2>&1; then
echo "[ok] $device"
else 
echo "[fail] $device"
fi
done 

echo ""
echo " Check Complete " 
