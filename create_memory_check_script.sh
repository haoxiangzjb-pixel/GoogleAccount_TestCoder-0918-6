#!/bin/bash

# 脚本：创建一个随机命名的内存检查脚本
# 作者：系统管理员
# 日期：$(date)

# 生成随机文件名
random_name="memory_check_$(date +%s%N | cut -c1-10).sh"

# 创建包含内存检查命令的随机命名脚本
cat > "$random_name" << 'EOF'
#!/bin/bash

# 随机生成的内存检查脚本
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
EOF

# 设置脚本执行权限
chmod +x "$random_name"

echo "已创建内存检查脚本: $random_name"
echo "脚本内容如下："
echo "----------------------------------------"
cat "$random_name"
echo "----------------------------------------"
echo "要执行此脚本，请运行: ./$random_name"