--- Функция для вычисления площади круга
-- @param radius Радиус круга
-- @return Площадь круга по формуле π * r²
function area_of_circle(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    return math.pi * radius * radius
end

-- Пример использования (закомментирован для предотвращения выполнения при импорте)
-- print("Площадь круга с радиусом 5: " .. area_of_circle(5))