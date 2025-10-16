// Определение структуры точки
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры точки
pub fn main() void {
    const my_point = Point{ .x = 3.5, .y = 7.2 };
    
    // Печать информации о точке в стандартный вывод
    std.debug.print("Point: x={d}, y={d}\n", .{ my_point.x, my_point.y });
}

const std = @import("std");