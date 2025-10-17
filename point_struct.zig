// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");

pub fn main() !void {
    // Создаем точку
    var point = Point.init(3.5, 7.2);
    
    // Выводим информацию о точке
    point.print();
    
    // Генерируем случайное имя файла
    var seed: u64 = @intCast(std.time.microTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    
    var filename_buffer: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    for (filename_buffer) |*byte| {
        byte.* = charset[random.uintLessThan(u32, charset.len)];
    }
    
    // Добавляем расширение к имени файла
    var full_filename_buffer: [20]u8 = undefined;
    @memcpy(full_filename_buffer[0..16], &filename_buffer);
    @memcpy(full_filename_buffer[16..20], ".dat");
    
    // Сохраняем точку в файл
    const file = try std.fs.cwd().createFile(&full_filename_buffer, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try std.json.stringify(point, .{}, file.writer());
    
    std.debug.print("Point saved to file: {s}\n", .{&full_filename_buffer});
}