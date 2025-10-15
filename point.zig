const std = @import("std");
const print = std.debug.print;
const File = std.fs.File;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    description: []const u8 = "A point in 2D space",
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.14,
        .y = 2.71,
    };

    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var file_name_buffer: [32]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{}.txt", .{rand.int(u32)});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll("Point coordinates:\n");
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "x: {d}\n", .{point.x}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "y: {d}\n", .{point.y}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Description: {s}\n", .{point.description}));
    
    print("Point data saved to file: {s}\n", .{file_name});
}