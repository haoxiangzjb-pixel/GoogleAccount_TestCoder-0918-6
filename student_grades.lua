-- Lua table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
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

-- Calculate average
local average_grade = calculate_average(student_grades)

-- Print results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Save to a random named file
local random_name = "student_data_" .. math.random(10000, 99999) .. ".lua"
local file = io.open(random_name, "w")

if file then
    file:write("-- Student grades data\n")
    file:write("local student_grades = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n")
    file:write("local average_grade = " .. average_grade .. "\n")
    file:write("return {grades = student_grades, average = average_grade}\n")
    
    file:close()
    print("\nData saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end