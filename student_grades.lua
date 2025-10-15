-- Lua table to store student grades
local student_grades = {
    {name = "Alice", grade = 95},
    {name = "Bob", grade = 87},
    {name = "Charlie", grade = 92},
    {name = "Diana", grade = 88},
    {name = "Eve", grade = 90}
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate and print the average
local avg_grade = calculate_average(student_grades)
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", avg_grade))

-- Return the table and average for use in other scripts
return {
    students = student_grades,
    average = avg_grade
}