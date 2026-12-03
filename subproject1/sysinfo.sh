#!/bin/bash

cd ~/linux-cli-project/subproject1

echo "user:" > sys_report.txt
whoami >> sys_report.txt

echo "date:" >> sys_report.txt
date >> sys_report.txt

echo "hostname:" >> sys_report.txt
hostname >> sys_report.txt

echo "pwd:" >> sys_report.txt
pwd >> sys_report.txt

echo "uptime:" >> sys_report.txt
uptime >> sys_report.txt

echo "disk:" >> sys_report.txt
df -h >> sys_report.txt

echo "memory:" >> sys_report.txt
free -h >> sys_report.txt

echo "processes:" >> sys_report.txt
ps aux | head -n 10 >> sys_report.txt

cat sys_report.txt
