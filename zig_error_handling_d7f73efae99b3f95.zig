const std = @import("std");

// Union enum para representar erros personalizados
const MathError = error{
    DivisionByZero,
    Overflow,
    InvalidInput,
};

// Função que retorna um erro usando union enum
fn divide(a: f64, b: f64) MathError!f64 {
    if (b == 0) {
        return MathError.DivisionByZero;
    }
    return a / b;
}

fn sqrtPositive(x: f64) MathError!f64 {
    if (x < 0) {
        return MathError.InvalidInput;
    }
    return @sqrt(x);
}

fn addLargeNumbers(a: u32, b: u32) MathError!u32 {
    const result = @as(u64, a) + @as(u64, b);
    if (result > std.math.maxInt(u32)) {
        return MathError.Overflow;
    }
    return @intCast(result);
}

pub fn main() void {
    const stdout = std.io.getStdOut().writer();

    // Exemplo 1: Divisão bem-sucedida
    const result1 = divide(10.0, 2.0) catch |err| {
        switch (err) {
            MathError.DivisionByZero => {
                stdout.print("Erro: Divisão por zero!\n", .{}) catch {};
                return;
            },
            MathError.Overflow => {
                stdout.print("Erro: Overflow!\n", .{}) catch {};
                return;
            },
            MathError.InvalidInput => {
                stdout.print("Erro: Entrada inválida!\n", .{}) catch {};
                return;
            },
        }
    };
    stdout.print("10.0 / 2.0 = {d}\n", .{result1}) catch {};

    // Exemplo 2: Tratando divisão por zero
    const result2 = divide(5.0, 0.0) catch |err| {
        switch (err) {
            MathError.DivisionByZero => {
                stdout.print("Capturado: Não é possível dividir por zero.\n", .{});
                return;
            },
            MathError.Overflow => unreachable,
            MathError.InvalidInput => unreachable,
        }
    };
    stdout.print("5.0 / 0.0 = {d}\n", .{result2}) catch {};

    // Exemplo 3: Raiz quadrada de número negativo
    const result3 = sqrtPositive(-4.0) catch |err| {
        switch (err) {
            MathError.InvalidInput => {
                stdout.print("Capturado: Raiz quadrada de número negativo não é permitida.\n", .{});
            },
            MathError.DivisionByZero => unreachable,
            MathError.Overflow => unreachable,
        }
    };

    // Exemplo 4: Soma com overflow
    const result4 = addLargeNumbers(std.math.maxInt(u32), 1) catch |err| {
        switch (err) {
            MathError.Overflow => {
                stdout.print("Capturado: Overflow detectado na soma!\n", .{});
            },
            MathError.DivisionByZero => unreachable,
            MathError.InvalidInput => unreachable,
        }
    };

    // Exemplo 5: Usando try com tratamento no final
    performCalculations() catch |err| {
        switch (err) {
            MathError.DivisionByZero => stdout.print("Erro global: Divisão por zero.\n", .{}) catch {},
            MathError.Overflow => stdout.print("Erro global: Overflow.\n", .{}) catch {},
            MathError.InvalidInput => stdout.print("Erro global: Entrada inválida.\n", .{}) catch {},
        }
    };
}

fn performCalculations() MathError!void {
    const stdout = std.io.getStdOut().writer();
    
    // Esta operação funciona
    const value = try divide(100.0, 5.0);
    stdout.print("Resultado com try: {d}\n", .{value}) catch {};
    
    // Se descomentar a linha abaixo, o erro será propagado
    // const invalid = try sqrtPositive(-1.0);
}
