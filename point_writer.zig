const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем имя файла с использованием текущего времени
    const timestamp = @as(u32, @intFromFloat(@round(@as(f64, @floatFromInt(std.time.milliTimestamp())) / 1000)));
    var file_name_buffer: [64]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{}.txt", .{timestamp});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point Data:\n");
    try file.writeAll("X: ");
    try file.writer().print("{d}\n", .{point.x});
    try file.writeAll("Y: ");
    try file.writer().print("{d}\n", .{point.y});
    
    print("Данные точки сохранены в файл: {s}\n", .{file_name});
}