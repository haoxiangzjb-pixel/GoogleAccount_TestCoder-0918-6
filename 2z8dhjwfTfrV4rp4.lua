-- Lua表存储学生成绩并计算平均分

-- 创建一个包含学生成绩的表
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分的函数
function calculate_average(grades_table)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades_table) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 输出所有学生成绩
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("学生: " .. student.name .. ", 成绩: " .. student.grade)
end

-- 计算并输出平均分
local average = calculate_average(student_grades)
print("\n平均分: " .. string.format("%.2f", average))

-- 返回表和平均分
return {
    students = student_grades,
    average = average
}