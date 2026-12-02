#!/bin/bash

echo "========================================"
echo "        SYSTEM INFORMATION"
echo "========================================"

echo ""
echo "Hostname:"
hostname

echo ""
echo "Operating System:"
grep PRETTY_NAME /etc/os-release | cut -d= -f2- | tr -d '"'

echo ""
echo "Kernel Version:"
uname -r

echo ""
echo "CPU:"
lscpu | grep "Model name" | cut -d: -f2 | xargs

echo ""
echo "CPU Cores:"
nproc

echo ""
echo "Memory:"
free -h | awk '/^Mem:/ {print "Total:", $2, "| Used:", $3, "| Available:", $7}'

echo ""
echo "Disk Usage:"
df -h / | awk 'NR==2 {print "Total:", $2, "| Used:", $3, "| Available:", $4, "| Usage:", $5}'

echo ""
echo "========================================"
