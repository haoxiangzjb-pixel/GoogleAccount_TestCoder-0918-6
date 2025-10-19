function area_of_circle(radius)
    if radius < 0 then
        return 0  -- Площадь не может быть отрицательной
    end
    return math.pi * radius * radius
end
print("Площадь круга с радиусом 5: " .. area_of_circle(5))
