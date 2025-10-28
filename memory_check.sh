#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report - $(date)"
echo "================================"
free -h
echo ""
echo "Detailed Memory Information:"
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
echo ""
echo "Memory Usage Percentage:"
echo "$(free | awk 'NR==2{printf "%.2f%%", $3*100/$2}') of total memory used"