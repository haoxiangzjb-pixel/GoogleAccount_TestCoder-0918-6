#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：系统管理员
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "----------------------------------------"

# 使用 free 命令获取内存信息
free -h

echo ""
echo "----------------------------------------"
echo "详细内存信息："
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "----------------------------------------"
echo "内存使用率百分比："
# 计算内存使用率
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem) * 100}")
echo "内存使用率: ${mem_percentage}%"

echo ""
echo "完成内存检查。"