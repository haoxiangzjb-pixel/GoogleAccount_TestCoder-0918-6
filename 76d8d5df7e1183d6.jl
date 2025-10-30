function solve_quadratic(a, b, c)
    # Проверяем, что a не равно нулю (иначе это не квадратное уравнение)
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю для квадратного уравнения")
    end
    
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    # Находим корни в зависимости от значения дискриминанта
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (повторяющийся)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования:
# a, b, c = 1, -5, 6  # для уравнения x^2 - 5x + 6 = 0
# roots = solve_quadratic(a, b, c)
# println("Корни уравнения: ", roots)