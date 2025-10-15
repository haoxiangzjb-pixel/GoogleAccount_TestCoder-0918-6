// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    description: []const u8 = "A point in 2D space",
};

// Пример использования структуры
const sample_point: Point = .{
    .x = 3.14,
    .y = 2.71,
    .description = "A point in 2D space",
};