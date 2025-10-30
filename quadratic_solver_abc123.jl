# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    # Check if 'a' is zero (which would make it a linear equation)
    if a == 0
        if b == 0
            # If both a and b are zero, there are no unknowns or infinite solutions
            if c == 0
                println("Infinite solutions (0 = 0)")
                return []
            else
                println("No solution (contradiction)")
                return []
            end
        else
            # Linear equation: bx + c = 0
            x = -c / b
            println("Linear equation solution: x = $x")
            return [x]
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        println("Two real roots: x1 = $x1, x2 = $x2")
        return [x1, x2]
    elseif discriminant == 0
        # One real root (repeated)
        x = -b / (2*a)
        println("One real root: x = $x")
        return [x]
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        println("Complex roots: x1 = $x1, x2 = $x2")
        return [x1, x2]
    end
end

# Example usage:
println("Example: Solve x^2 - 5x + 6 = 0")
roots = solve_quadratic(1, -5, 6)
println("Roots: ", roots)

println("\nExample: Solve x^2 + 2x + 5 = 0 (complex roots)")
roots = solve_quadratic(1, 2, 5)
println("Roots: ", roots)

println("\nExample: Solve 2x^2 - 4x + 2 = 0 (repeated root)")
roots = solve_quadratic(2, -4, 2)
println("Roots: ", roots)