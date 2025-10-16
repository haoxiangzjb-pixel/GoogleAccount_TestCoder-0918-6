// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    // Вывод в stderr для отладки, так как Zig требует использования вывода
    @import("std").debug.print("Point: x={d}, y={d}\n", .{ point.x, point.y });
}