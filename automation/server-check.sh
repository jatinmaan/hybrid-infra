#!/bin/bash
echo "Enter Server Name :"
read web_server
echo "Enter IP address:"
read ip_add
Today=$(date +%y-%m-%d) 

echo "=== Server Report ==="
echo "Server: $web_server"
echo "IP: $ip_add"
echo "Checked on: $Today"

