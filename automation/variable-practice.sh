#!/bin/bash

# variable practice

#1. Hardcoded Variables

Engineer="Jatin"
Role="Security Engineer"
Company="Hybrid-Infra"

echo "==Engineer Profile=="
echo "Name: $Engineer"
echo "Role: $Role"
echo "Company: $Company"
echo  ""

#2. Command Output
Today=$(date +%y-%m-%d)
Uptime=$(uptime -p)
User_Count=$(cat /etc/password |wc -l)

echo "==System Info=="
echo "Date: $Today"
echo "Uptime: $Uptime"
echo "Total users: $User_Count"

#3. User Input 
echo "==Input Practice=="
echo "What is your favorite Linux Command?"
read FAC_CMD
echo "What is your server name?"
read SERVER
echo ""
echo "Nicel your favourite command: $FAV_CMD"
echo "your server name is: $SERVER"
echo ""
echo "==Script Complete=="

