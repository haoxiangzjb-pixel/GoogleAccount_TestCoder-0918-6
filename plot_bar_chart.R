# 创建示例数据
data <- data.frame(
  category = c("A", "B", "C", "D"),
  values = c(23, 45, 56, 78)
)

# 绘制柱状图
barplot(data$values, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")

# 保存图形到文件
png("bar_chart.png")
barplot(data$values, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")
dev.off()

print("柱状图已绘制并保存为 bar_chart.png")