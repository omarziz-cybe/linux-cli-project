#!/bin/bash

mkdir -p ~/linux-cli-project/subproject1
cd ~/linux-cli-project/subproject1 || exit 1

echo "user (whoami - current logged-in user):" > sys_report.txt
whoami >> sys_report.txt

echo "date (date - current system date and time):" >> sys_report.txt
date >> sys_report.txt

echo "hostname (hostname - machine network name):" >> sys_report.txt
hostname >> sys_report.txt

echo "pwd (pwd - current working directory):" >> sys_report.txt
pwd >> sys_report.txt

echo "uptime (uptime - how long system has been running and load):" >> sys_report.txt
uptime >> sys_report.txt

echo "disk (df -h - disk space usage):" >> sys_report.txt
df -h >> sys_report.txt

echo "memory (free -h - RAM and swap usage):" >> sys_report.txt
free -h >> sys_report.txt

echo "processes (ps aux - top 10 running processes):" >> sys_report.txt
ps aux | head -n 10 >> sys_report.txt

cat sys_report.txt
