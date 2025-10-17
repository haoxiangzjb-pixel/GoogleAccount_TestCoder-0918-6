local function area_of_circle(radius)
    if radius < 0 then return 0 end
    return math.pi * radius * radius
end
return area_of_circle
