#!/bin/bash

# 检查系统内存使用情况的脚本
echo "系统内存使用情况："
free -h

echo -e "\n详细内存信息："
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo -e "\n内存使用率："
mem_usage=$(free | awk 'NR==2{printf "%.2f", $3*100/$2}')
echo "内存使用率: ${mem_usage}%"

# 创建随机命名的脚本文件
random_name=$(mktemp --suffix=.sh)
echo "正在将此脚本保存到随机命名的文件: $random_name"

# 将当前脚本内容复制到随机命名的文件
cat "$0" > "$random_name"

# 给新文件添加执行权限
chmod +x "$random_name"

echo "脚本已保存并设置为可执行：$random_name"