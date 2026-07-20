#!/bin/bash
Device="8.8.8.8"

if ping -c 2 -W 1 "$Device" > /dev/null 2>&1; then
echo "[ok] $Device is  reachable"
else 
echo "[Fail] $Device is not reachable"
fi
