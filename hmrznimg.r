# 柱状图代码
data <- data.frame(
  category = c("A", "B", "C", "D"),
  value = c(10, 25, 15, 30)
)

barplot(data$value, 
        names.arg = data$category,
        main = "柱状图示例",
        xlab = "类别",
        ylab = "数值",
        col = "steelblue")
